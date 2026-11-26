import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import '../core/database/app_database.dart';
import '../core/domain/garage_repository.dart';
import '../core/localization/generated/app_localizations.dart';
import '../core/services/attachment_store.dart';
import '../core/services/backup_service.dart';
import '../core/services/notification_scheduler.dart';
import '../core/services/preferences.dart';
import '../core/theme/midnight_garage.dart';
import '../features/backup/backup_screen.dart';
import '../features/dashboard/dashboard_screen.dart';
import '../features/garage/presentation/garage_screen.dart';
import '../features/insights/insights_screen.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/records/presentation/history_screen.dart';
import '../features/records/presentation/record_form_screen.dart';
import '../features/reports/reports_screen.dart';
import '../features/settings/app_lock_gate.dart';
import '../features/settings/settings_screen.dart';
import '../features/splash/splash_screen.dart';
import 'garage_cubit.dart';

class OdoLoomBootstrap extends StatefulWidget {
  const OdoLoomBootstrap({
    super.key,
    this.openDatabase = AppDatabase.new,
    this.loadPreferences = Preferences.load,
    this.openAttachments = AttachmentStore.new,
  });

  final AppDatabase Function() openDatabase;
  final Future<Preferences> Function() loadPreferences;
  final AttachmentStore Function() openAttachments;

  @override
  State<OdoLoomBootstrap> createState() => _OdoLoomBootstrapState();
}

class _OdoLoomBootstrapState extends State<OdoLoomBootstrap> {
  late Future<_AppDependencies> _loading = _initialize();
  _AppDependencies? _dependencies;

  Future<_AppDependencies> _initialize() async {
    final preferences = await widget.loadPreferences();
    final database = widget.openDatabase();
    final attachments = widget.openAttachments();
    NotificationScheduler? notifications;
    try {
      await database.initialize();
      await attachments.initialize();
      await attachments.removeOrphans(database);
      final vehicles = await database.watchVehicles().first;
      notifications = NotificationScheduler(database, preferences);
      await notifications.initialize();
      final backup = BackupService(
        database,
        database,
        attachments,
        preferences,
        notifications,
      );
      final result = _AppDependencies(
        database,
        preferences,
        attachments,
        notifications,
        backup,
        vehicles,
      );
      if (!mounted) {
        result.dispose();
        throw StateError('Application is closed.');
      }
      final locator = GetIt.I;
      locator.registerSingleton<GarageRepository>(database);
      locator.registerSingleton<Preferences>(preferences);
      locator.registerSingleton<AttachmentStore>(attachments);
      locator.registerSingleton<NotificationScheduler>(notifications);
      locator.registerSingleton<BackupService>(backup);
      _dependencies = result;
      return result;
    } catch (_) {
      if (mounted) {
        notifications?.dispose();
        preferences.dispose();
        await database.close();
      }
      rethrow;
    }
  }

  @override
  void dispose() {
    if (_dependencies != null) {
      unawaited(GetIt.I.reset());
      _dependencies!.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<_AppDependencies>(
    future: _loading,
    builder: (context, snapshot) {
      final dependencies = snapshot.data;
      if (dependencies != null) return _OdoLoomApp(dependencies);
      return MaterialApp(
        title: 'OdoLoom',
        debugShowCheckedModeBanner: false,
        theme: GarageTheme.build(Brightness.dark),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: SplashScreen(
          retry: snapshot.hasError
              ? () => setState(() => _loading = _initialize())
              : null,
        ),
      );
    },
  );
}

final class _AppDependencies {
  const _AppDependencies(
    this.database,
    this.preferences,
    this.attachments,
    this.notifications,
    this.backup,
    this.vehicles,
  );

  final AppDatabase database;
  final Preferences preferences;
  final AttachmentStore attachments;
  final NotificationScheduler notifications;
  final BackupService backup;
  final List<Vehicle> vehicles;

  void dispose() {
    notifications.dispose();
    preferences.dispose();
    unawaited(database.close());
  }
}

class _OdoLoomApp extends StatefulWidget {
  const _OdoLoomApp(this.dependencies);

  final _AppDependencies dependencies;

  @override
  State<_OdoLoomApp> createState() => _OdoLoomAppState();
}

class _OdoLoomAppState extends State<_OdoLoomApp> {
  late final _AppDependencies _deps = widget.dependencies;
  late final Preferences _preferences = _deps.preferences;
  late final GoRouter _router = _makeRouter();

  GoRouter _makeRouter() {
    final entryPoint = !_preferences.onboardingComplete
        ? '/onboarding'
        : _deps.vehicles.isEmpty
        ? '/vehicles/new?setup=1'
        : '/';
    return GoRouter(
      initialLocation: entryPoint,
      redirect: (context, state) {
        if (!_preferences.onboardingComplete &&
            state.uri.path != '/onboarding') {
          return '/onboarding';
        }
        if (_preferences.onboardingComplete &&
            state.uri.path == '/onboarding') {
          return '/';
        }
        return null;
      },
      errorBuilder: (context, state) => Scaffold(
        appBar: AppBar(title: const Text('OdoLoom')),
        body: Center(
          child: FilledButton(
            onPressed: () => context.go('/'),
            child: Text(AppLocalizations.of(context).home),
          ),
        ),
      ),
      routes: [
        GoRoute(
          path: '/onboarding',
          pageBuilder: (context, state) => _page(
            state,
            OnboardingScreen(
              onComplete: () async {
                await _preferences.set('onboardingComplete', true);
                if (context.mounted) context.go('/vehicles/new?setup=1');
              },
            ),
          ),
        ),
        StatefulShellRoute.indexedStack(
          builder: (context, state, shell) => _AppShell(shell),
          branches: [
            _branch(
              '/',
              (state) => DashboardScreen(
                repository: _deps.database,
                preferences: _preferences,
                attachments: _deps.attachments,
              ),
            ),
            _branch('/garage', (_) => const GarageScreen()),
            _branch('/history', (_) => const HistoryScreen()),
            _branch(
              '/insights',
              (state) => InsightsScreen(
                repository: _deps.database,
                preferences: _preferences,
                vehicleId: state.uri.queryParameters['vehicle'],
              ),
            ),
            _branch(
              '/settings',
              (_) => SettingsScreen(
                repository: _deps.database,
                preferences: _preferences,
                attachments: _deps.attachments,
                notifications: _deps.notifications,
                backup: _deps.backup,
              ),
            ),
          ],
        ),
        _route('/vehicles/new', (_) => const VehicleFormScreen()),
        _route(
          '/vehicle/:vehicleId',
          (state) => VehicleDetailScreen(
            vehicleId: state.pathParameters['vehicleId']!,
          ),
        ),
        _route(
          '/vehicle/:vehicleId/edit',
          (state) =>
              VehicleFormScreen(vehicleId: state.pathParameters['vehicleId']!),
        ),
        _route(
          '/records',
          (state) => HistoryScreen(
            vehicleId: state.uri.queryParameters['vehicle'],
            type: _entryKind(state),
          ),
        ),
        _route(
          '/records/new',
          (state) => RecordFormScreen(
            vehicleId: state.uri.queryParameters['vehicle'],
            type: _entryKind(state),
          ),
        ),
        _route(
          '/records/:id',
          (state) => RecordDetailScreen(recordId: state.pathParameters['id']!),
        ),
        _route(
          '/records/:id/edit',
          (state) => RecordFormScreen(recordId: state.pathParameters['id']!),
        ),
        _route('/expense-settings', (_) => const ExpenseSettingsScreen()),
        _route('/backup', (_) => BackupScreen(service: _deps.backup)),
        _route(
          '/reports',
          (state) => ReportsScreen(
            repository: _deps.database,
            preferences: _preferences,
            vehicleId: state.uri.queryParameters['vehicle'],
          ),
        ),
      ],
    );
  }

  static EntryKind? _entryKind(GoRouterState state) => EntryKind.values
      .where((kind) => kind.name == state.uri.queryParameters['type'])
      .firstOrNull;

  StatefulShellBranch _branch(
    String path,
    Widget Function(GoRouterState) screen,
  ) => StatefulShellBranch(
    routes: [
      _route(
        path,
        (state) => ListenableBuilder(
          listenable: _preferences,
          builder: (_, _) => screen(state),
        ),
      ),
    ],
  );

  static GoRoute _route(String path, Widget Function(GoRouterState) screen) =>
      GoRoute(
        path: path,
        pageBuilder: (_, state) => _page(state, screen(state)),
      );

  static Page<void> _page(GoRouterState state, Widget screen) =>
      CustomTransitionPage<void>(
        key: state.pageKey,
        transitionDuration: GarageTheme.standard,
        reverseTransitionDuration: GarageTheme.short,
        child: screen,
        transitionsBuilder: (context, animation, secondary, child) =>
            MediaQuery.disableAnimationsOf(context)
            ? child
            : FadeTransition(
                opacity: animation.drive(CurveTween(curve: Curves.easeOut)),
                child: child,
              ),
      );

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => GarageCubit(_deps.database, _preferences, _deps.vehicles),
    child: ListenableBuilder(
      listenable: _preferences,
      builder: (context, _) => MaterialApp.router(
        title: 'OdoLoom',
        debugShowCheckedModeBanner: false,
        theme: GarageTheme.build(Brightness.light),
        darkTheme: GarageTheme.build(Brightness.dark),
        themeMode: _preferences.themeMode,
        locale: _preferences.locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: _router,
        builder: (context, child) {
          final media = MediaQuery.of(context);
          return MediaQuery(
            data: media.copyWith(
              disableAnimations:
                  media.disableAnimations || _preferences.reducedMotion,
            ),
            child: AppLockGate(
              preferences: _preferences,
              child: child ?? const SizedBox.shrink(),
            ),
          );
        },
      ),
    ),
  );
}

class _AppShell extends StatelessWidget {
  const _AppShell(this.shell);
  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final selected = shell.currentIndex;
    final vehicle = context.select<GarageCubit, Vehicle?>(
      (cubit) => cubit.state.active,
    );
    final tabs = [
      (Icons.space_dashboard_outlined, texts.home),
      (Icons.directions_car_outlined, texts.garage),
      (Icons.history_rounded, texts.history),
      (Icons.insights_outlined, texts.insights),
      (Icons.settings_outlined, texts.settings),
    ];
    return Scaffold(
      body: shell,
      floatingActionButton: switch (selected) {
        0 || 2 => FloatingActionButton(
          heroTag: null,
          tooltip: texts.quickAdd,
          backgroundColor: theme.colorScheme.primary,
          foregroundColor: theme.colorScheme.onPrimary,
          onPressed: () => _quickAdd(context, vehicle),
          child: const Icon(Icons.add_rounded, size: 29),
        ),
        _ => null,
      },
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainer,
          border: Border(top: BorderSide(color: theme.colorScheme.outline)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
            child: Row(
              children: [
                for (final (index, (icon, label)) in tabs.indexed)
                  Expanded(
                    child: Semantics(
                      selected: index == selected,
                      button: true,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(15),
                        onTap: () {
                          HapticFeedback.selectionClick();
                          shell.goBranch(
                            index,
                            initialLocation: index == selected,
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              AnimatedContainer(
                                duration: GarageTheme.motion(
                                  context,
                                  GarageTheme.short,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 4,
                                ),
                                width: index == selected ? 44 : 28,
                                decoration: BoxDecoration(
                                  color: index == selected
                                      ? theme.colorScheme.primary
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  icon,
                                  size: 21,
                                  color: index == selected
                                      ? theme.colorScheme.onPrimary
                                      : theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                label,
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.labelSmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _quickAdd(BuildContext context, Vehicle? vehicle) async {
    final t = AppLocalizations.of(context);
    if (vehicle == null) {
      context.push('/vehicles/new');
      return;
    }
    final selected = await showModalBottomSheet<EntryKind>(
      context: context,
      useSafeArea: true,
      sheetAnimationStyle: MediaQuery.disableAnimationsOf(context)
          ? AnimationStyle.noAnimation
          : null,
      builder: (context) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(18, 0, 18, 14),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 6),
              child: Text(
                t.quickAdd,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            for (final (kind, label) in [
              vehicle.isElectric
                  ? (EntryKind.charging, t.addCharging)
                  : (EntryKind.fuel, t.addFuel),
              (EntryKind.expense, t.addExpense),
              (EntryKind.service, t.addService),
              (EntryKind.reminder, t.addReminder),
              (EntryKind.odometer, t.addOdometer),
            ])
              ListTile(
                leading: Icon(entryIcon(kind)),
                title: Text(label),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.pop(context, kind),
              ),
          ],
        ),
      ),
    );
    if (!context.mounted || selected == null) return;
    context.push(
      '/records/new?type=${selected.name}&vehicle=${Uri.encodeQueryComponent(vehicle.id)}',
    );
  }
}
