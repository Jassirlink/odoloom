import 'dart:io';
import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../app/garage_cubit.dart';
import '../../core/domain/garage_repository.dart';
import '../../core/localization/generated/app_localizations.dart';
import '../../core/services/attachment_store.dart';
import '../../core/services/preferences.dart';
import '../../core/theme/midnight_garage.dart';
import '../../core/widgets/garage_art.dart';
import '../insights/metric_format.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    required this.repository,
    required this.preferences,
    required this.attachments,
  });

  final GarageRepository repository;
  final Preferences preferences;
  final AttachmentStore attachments;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _combined = false;
  late final _pending = widget.repository.watchEntries(
    const EntryFilter(kinds: {EntryKind.reminder}, completed: false, limit: 1),
  );

  @override
  Widget build(BuildContext context) {
    final garage = context.watch<GarageCubit>().state;
    final texts = AppLocalizations.of(context);
    final vehicle = garage.active;
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: Row(
          children: [
            const GarageMark(size: 36),
            const SizedBox(width: 7),
            const Flexible(
              child: Text(
                'odoloom.',
                style: TextStyle(fontWeight: FontWeight.w900),
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 12),
            child: IconButton(
              tooltip: texts.upcomingReminders,
              onPressed: () => context.push('/records?type=reminder'),
              icon: StreamBuilder<List<Entry>>(
                stream: _pending,
                builder: (_, snapshot) => Badge(
                  isLabelVisible: snapshot.data?.isNotEmpty ?? false,
                  child: Icon(
                    Icons.notifications_none_rounded,
                    color: colors.primary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: garage.failed
          ? Center(child: Text(texts.loadError))
          : vehicle == null
          ? GarageEmpty(onAdd: () => context.push('/vehicles/new'))
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: CustomScrollView(
                  slivers: [
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
                      sliver: SliverList.list(
                        children: [
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: PopupMenuButton<String>(
                              tooltip: texts.garage,
                              onSelected: (value) {
                                setState(() => _combined = value.isEmpty);
                                if (value.isNotEmpty) {
                                  context.read<GarageCubit>().select(value);
                                }
                              },
                              itemBuilder: (_) => [
                                if (garage.vehicles.length > 1)
                                  PopupMenuItem(
                                    value: '',
                                    child: Text(texts.allVehicles),
                                  ),
                                for (final item in garage.vehicles)
                                  PopupMenuItem(
                                    value: item.id,
                                    child: Text(item.name),
                                  ),
                              ],
                              child: Chip(
                                avatar: Icon(
                                  _combined
                                      ? Icons.garage_outlined
                                      : Icons.directions_car_outlined,
                                  size: 19,
                                ),
                                label: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Flexible(
                                      child: Text(
                                        _combined
                                            ? texts.allVehicles
                                            : vehicle.name,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    const SizedBox(width: 5),
                                    const Icon(
                                      Icons.keyboard_arrow_down,
                                      size: 18,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          _Entrance(
                            start: 0,
                            child: AnimatedSwitcher(
                              duration: GarageTheme.motion(context),
                              child: _VehicleCard(
                                key: ValueKey((_combined, vehicle.id)),
                                vehicle: vehicle,
                                combined: _combined,
                                attachments: widget.attachments,
                                preferences: widget.preferences,
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: [
                              for (final (kind, icon, label) in [
                                vehicle.isElectric
                                    ? (
                                        EntryKind.charging,
                                        Icons.bolt_rounded,
                                        texts.addCharging,
                                      )
                                    : (
                                        EntryKind.fuel,
                                        Icons.local_gas_station_outlined,
                                        texts.addFuel,
                                      ),
                                (
                                  EntryKind.expense,
                                  Icons.receipt_long_outlined,
                                  texts.addExpense,
                                ),
                                (
                                  EntryKind.service,
                                  Icons.build_outlined,
                                  texts.addService,
                                ),
                              ])
                                ActionChip(
                                  avatar: Icon(icon, size: 18),
                                  label: Text(label),
                                  onPressed: () => context.push(
                                    '/records/new?type=${kind.name}&vehicle=${Uri.encodeQueryComponent(vehicle.id)}',
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          _Entrance(
                            start: .18,
                            child: _DashboardData(
                              key: ValueKey(_combined ? '' : vehicle.id),
                              vehicle: _combined ? null : vehicle,
                              repository: widget.repository,
                              preferences: widget.preferences,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

class _Entrance extends StatelessWidget {
  const _Entrance({required this.start, required this.child});

  final double start;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 430),
      curve: Interval(start, 1, curve: Curves.easeOutCubic),
      tween: Tween(begin: 0, end: 1),
      builder: (_, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, 8 * (1 - value)),
          child: child,
        ),
      ),
      child: child,
    );
  }
}

class GarageEmpty extends StatelessWidget {
  const GarageEmpty({super.key, required this.onAdd});
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 350),
          child: Column(
            children: [
              TweenAnimationBuilder(
                tween: Tween<double>(begin: .84, end: 1),
                duration: GarageTheme.motion(
                  context,
                  const Duration(milliseconds: 450),
                ),
                curve: Curves.easeOutCubic,
                builder: (context, value, child) =>
                    Transform.scale(scale: value, child: child),
                child: const SizedBox(height: 165, child: VehicleArt()),
              ),
              Text(
                texts.emptyGarage,
                style: theme.textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                texts.emptyGarageBody,
                style: theme.textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 22),
              FilledButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add),
                label: Text(texts.addVehicle),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VehicleCard extends StatelessWidget {
  const _VehicleCard({
    super.key,
    required this.vehicle,
    required this.combined,
    required this.attachments,
    required this.preferences,
  });

  final Vehicle vehicle;
  final bool combined;
  final AttachmentStore attachments;
  final Preferences preferences;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final texts = AppLocalizations.of(context);
    final image = vehicle.imagePath;
    final File? photo =
        !combined && image != null && AttachmentStore.isReference(image)
        ? attachments.resolve(image)
        : null;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: PressScale(
        onTap: combined
            ? null
            : () => context.push('/vehicle/${Uri.encodeComponent(vehicle.id)}'),
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                colors.surfaceContainerHigh,
                colors.surface,
                colors.surfaceContainer,
              ],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(19),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            combined ? texts.allVehicles : vehicle.name,
                            style: theme.textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 5),
                          if (!combined)
                            Text(
                              vehicle.registration.isEmpty
                                  ? vehicle.type.label
                                  : vehicle.registration,
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                        ],
                      ),
                    ),
                    Icon(
                      combined
                          ? Icons.garage_outlined
                          : Icons.north_east_rounded,
                      color: colors.primary,
                    ),
                  ],
                ),
                SizedBox(
                  height: 145,
                  width: double.infinity,
                  child: photo == null
                      ? VehicleArt(type: vehicle.type)
                      : Image.file(
                          photo,
                          fit: BoxFit.cover,
                          cacheWidth: 850,
                          errorBuilder: (_, _, _) =>
                              VehicleArt(type: vehicle.type),
                        ),
                ),
                if (!combined) ...[
                  Text(
                    texts.odometer,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  TweenAnimationBuilder<double>(
                    duration: GarageTheme.motion(
                      context,
                      const Duration(milliseconds: 580),
                    ),
                    tween: Tween(
                      begin: vehicle.currentOdometer * .92,
                      end: vehicle.currentOdometer,
                    ),
                    curve: Curves.easeOutCubic,
                    builder: (context, value, _) => Text(
                      distanceText(context, value, preferences),
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontFeatures: GarageTheme.numbers,
                        color: colors.primary,
                      ),
                    ),
                  ),
                  if (vehicle.tankCapacity case final capacity?
                      when !vehicle.isElectric)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        vehicle.fuelType == FuelType.cng
                            ? '${decimal(context, capacity)} kg · ${vehicle.fuelType.label}'
                            : '${decimal(context, preferences.toDisplayFuel(capacity))} ${preferences.fuelUnit} · ${vehicle.fuelType.label}',
                        style: theme.textTheme.labelMedium,
                      ),
                    ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DashboardData extends StatefulWidget {
  const _DashboardData({
    super.key,
    required this.repository,
    required this.preferences,
    this.vehicle,
  });

  final GarageRepository repository;
  final Preferences preferences;
  final Vehicle? vehicle;

  @override
  State<_DashboardData> createState() => _DashboardDataState();
}

class _DashboardDataState extends State<_DashboardData> {
  late final DateTime _today = DateTime.now();
  late final DateTime _month = DateTime(_today.year, _today.month);
  late final _overview = widget.repository.watchSummary(
    EntryFilter(
      vehicleId: widget.vehicle?.id,
      start: _month,
      end: DateTime(_today.year, _today.month + 1),
    ),
  );
  late final _spending = widget.repository.watchSummary(
    EntryFilter(
      vehicleId: widget.vehicle?.id,
      start: DateTime(_today.year, _today.month - 5),
    ),
  );
  late final _allTime = widget.repository.watchSummary(
    EntryFilter(vehicleId: widget.vehicle?.id),
  );
  late final _recent = widget.repository.watchEntries(
    EntryFilter(vehicleId: widget.vehicle?.id, limit: 5),
  );
  late final _reminders = widget.repository.watchEntries(
    const EntryFilter(
      kinds: {EntryKind.reminder},
      completed: false,
      useDueDate: true,
      newestFirst: false,
      limit: 100,
    ),
  );
  late final _services = widget.repository.watchEntries(
    EntryFilter(
      vehicleId: widget.vehicle?.id,
      kinds: const {EntryKind.service},
      limit: 20,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final preferences = widget.preferences;
    final currency = preferences.currency;
    final query = widget.vehicle == null
        ? ''
        : '&vehicle=${Uri.encodeQueryComponent(widget.vehicle!.id)}';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(t.thisMonth, style: theme.textTheme.titleLarge),
        const SizedBox(height: 12),
        StreamBuilder<GarageSnapshot>(
          stream: _overview,
          builder: (context, snapshot) {
            if (snapshot.hasError) return Text(t.loadError);
            if (!snapshot.hasData) return const LinearProgressIndicator();
            final stats = snapshot.data!;
            return Column(
              children: [
                MetricTile(
                  icon: Icons.payments_outlined,
                  title: t.totalExpenses,
                  value: stats.totals.isEmpty
                      ? null
                      : stats.totals.entries
                            .map((e) => money(context, e.value, e.key))
                            .join(' · '),
                ),
                MetricTile(
                  icon: Icons.route_outlined,
                  title: t.distance,
                  value: stats.distance == null
                      ? null
                      : distanceText(context, stats.distance!, preferences),
                ),
                MetricTile(
                  icon: Icons.show_chart_rounded,
                  title: t.costPerDistance,
                  value: stats.costPerKilometre[currency] == null
                      ? null
                      : '${money(context, (stats.costPerKilometre[currency]! * preferences.fromDisplayDistance(1)).round(), currency)}/${preferences.distanceUnit}',
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 17),
        StreamBuilder<GarageSnapshot>(
          stream: _allTime,
          builder: (context, snapshot) {
            if (snapshot.hasError) return Text(t.loadError);
            if (!snapshot.hasData) return const LinearProgressIndicator();
            final stats = snapshot.data!;
            final electric = widget.vehicle?.isElectric ?? false;
            final unit = electric ? 'kWh' : stats.fuelEfficiencyUnit;
            final value = electric
                ? stats.energyEfficiency
                : stats.fuelEfficiency;
            final alternate = widget.vehicle == null
                ? stats.energyEfficiency
                : null;
            return Column(
              children: [
                EfficiencyGauge(
                  title: electric ? t.energyEfficiency : t.fuelEfficiency,
                  value: value,
                  unit: unit,
                  preferences: preferences,
                ),
                if (alternate != null)
                  EfficiencyGauge(
                    title: t.energyEfficiency,
                    value: alternate,
                    unit: 'kWh',
                    preferences: preferences,
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 24),
        Text(t.monthlySpending, style: theme.textTheme.titleLarge),
        const SizedBox(height: 12),
        StreamBuilder<GarageSnapshot>(
          stream: _spending,
          builder: (context, snapshot) {
            if (snapshot.hasError) return Text(t.loadError);
            if (!snapshot.hasData) return const LinearProgressIndicator();
            final points = snapshot.data!.monthlyTotals
                .where((e) => e.currency == currency)
                .toList();
            return SpendingChart(
              values: points,
              currency: currency,
              monthly: true,
            );
          },
        ),
        const SizedBox(height: 18),
        _Heading(
          title: t.upcomingReminders,
          onTap: () => context.push('/records?type=reminder$query'),
        ),
        StreamBuilder<List<Entry>>(
          stream: _reminders,
          builder: (context, snapshot) {
            if (snapshot.hasError) return Text(t.loadError);
            if (!snapshot.hasData) return const LinearProgressIndicator();
            final reminders =
                snapshot.data!
                    .where(
                      (entry) =>
                          widget.vehicle == null ||
                          entry.vehicleId == null ||
                          entry.vehicleId == widget.vehicle!.id,
                    )
                    .toList()
                  ..sort(
                    (a, b) => (a.dueDate ?? DateTime.utc(9999)).compareTo(
                      b.dueDate ?? DateTime.utc(9999),
                    ),
                  );
            if (reminders.isEmpty) return Text(t.noReminders);
            return Column(
              children: [
                for (final entry in reminders.take(4))
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.event_available_outlined),
                    title: Text(entry.title),
                    subtitle: Text(
                      entry.dueDate != null
                          ? dateText(context, entry.dueDate!, preferences)
                          : entry.dueOdometer != null
                          ? distanceText(
                              context,
                              entry.dueOdometer!,
                              preferences,
                            )
                          : entry.kind.label,
                    ),
                    onTap: () => context.push(
                      '/records/${Uri.encodeComponent(entry.id)}',
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 14),
        _Heading(
          title: t.nextService,
          onTap: () => context.push('/records?type=service$query'),
        ),
        StreamBuilder<List<Entry>>(
          stream: _services,
          builder: (context, snapshot) {
            if (snapshot.hasError) return Text(t.loadError);
            if (!snapshot.hasData) return const LinearProgressIndicator();
            final service = snapshot.data!
                .where((e) => e.dueDate != null || e.dueOdometer != null)
                .firstOrNull;
            if (service == null) return Text(t.noService);
            return ListTile(
              leading: const Icon(Icons.build_circle_outlined),
              contentPadding: EdgeInsets.zero,
              title: Text(service.title),
              subtitle: Text(
                [
                  if (service.dueDate != null)
                    dateText(context, service.dueDate!, preferences),
                  if (service.dueOdometer != null)
                    distanceText(context, service.dueOdometer!, preferences),
                ].join(' · '),
              ),
              onTap: () =>
                  context.push('/records/${Uri.encodeComponent(service.id)}'),
            );
          },
        ),
        const SizedBox(height: 14),
        _Heading(title: t.recentActivity, onTap: () => context.go('/history')),
        StreamBuilder<List<Entry>>(
          stream: _recent,
          builder: (context, snapshot) {
            if (snapshot.hasError) return Text(t.loadError);
            if (!snapshot.hasData) return const LinearProgressIndicator();
            final records = snapshot.data!;
            if (records.isEmpty) return Text(t.noActivity);
            return Column(
              children: [
                for (final entry in records)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(entryIcon(entry.kind)),
                    title: Text(
                      entry.title.isEmpty ? entry.kind.label : entry.title,
                    ),
                    subtitle: Text(dateText(context, entry.date, preferences)),
                    trailing: entry.amountMinor == null
                        ? null
                        : Text(
                            money(context, entry.amountMinor!, entry.currency),
                          ),
                    onTap: () => context.push(
                      '/records/${Uri.encodeComponent(entry.id)}',
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

IconData entryIcon(EntryKind kind) => switch (kind) {
  EntryKind.fuel => Icons.local_gas_station_outlined,
  EntryKind.charging => Icons.bolt_rounded,
  EntryKind.expense => Icons.receipt_long_outlined,
  EntryKind.service => Icons.build_outlined,
  EntryKind.odometer => Icons.speed_rounded,
  EntryKind.reminder => Icons.notifications_none,
  EntryKind.document => Icons.description_outlined,
  EntryKind.warranty => Icons.verified_user_outlined,
};

class _Heading extends StatelessWidget {
  const _Heading({required this.title, required this.onTap});
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Text(title, style: Theme.of(context).textTheme.titleLarge),
      ),
      TextButton(
        onPressed: onTap,
        child: Text(AppLocalizations.of(context).viewAll),
      ),
    ],
  );
}

class MetricTile extends StatelessWidget {
  const MetricTile({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String? value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        tileColor: theme.colorScheme.surfaceContainer,
        leading: Icon(icon, color: theme.colorScheme.primary),
        title: Text(title),
        subtitle: Text(
          value ?? AppLocalizations.of(context).noData,
          style: value == null
              ? null
              : theme.textTheme.titleMedium?.copyWith(
                  fontFeatures: GarageTheme.numbers,
                ),
        ),
      ),
    );
  }
}

class EfficiencyGauge extends StatelessWidget {
  const EfficiencyGauge({
    super.key,
    required this.title,
    required this.value,
    this.unit,
    required this.preferences,
  });

  final String title;
  final double? value;
  final String? unit;
  final Preferences preferences;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final measured = value;
    if (measured == null) {
      return MetricTile(icon: Icons.speed_rounded, title: title, value: null);
    }
    final display = convertedEfficiency(measured, unit, preferences);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Row(
            children: [
              SizedBox(
                width: 77,
                height: 61,
                child: TweenAnimationBuilder<double>(
                  duration: GarageTheme.motion(
                    context,
                    const Duration(milliseconds: 660),
                  ),
                  tween: Tween(
                    begin: 0,
                    end: (measured / (unit == 'kWh' ? 13 : 32)).clamp(.04, 1),
                  ),
                  curve: Curves.easeOutCubic,
                  builder: (_, value, _) => RepaintBoundary(
                    child: CustomPaint(
                      painter: _GaugePainter(value, theme.colorScheme),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.textTheme.labelLarge),
                    Text(
                      '${decimal(context, display)} ${efficiencyLabel(unit, preferences)}',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: theme.colorScheme.primary,
                        fontFeatures: GarageTheme.numbers,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GaugePainter extends CustomPainter {
  const _GaugePainter(this.value, this.colors);
  final double value;
  final ColorScheme colors;

  @override
  void paint(Canvas canvas, Size size) {
    final circle = Rect.fromCenter(
      center: Offset(size.width / 2, 36),
      width: 56,
      height: 56,
    );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;
    const start = math.pi * .82;
    const sweep = math.pi * 1.36;
    canvas.drawArc(circle, start, sweep, false, paint..color = colors.outline);
    canvas.drawArc(
      circle,
      start,
      sweep * value,
      false,
      paint..color = colors.primary,
    );
    final center = circle.center;
    final angle = start + sweep * value;
    canvas.drawLine(
      center,
      center + Offset(math.cos(angle), math.sin(angle)) * 17,
      paint..strokeWidth = 2.4,
    );
  }

  @override
  bool shouldRepaint(_GaugePainter oldDelegate) =>
      oldDelegate.value != value || oldDelegate.colors != colors;
}

class SpendingChart extends StatelessWidget {
  const SpendingChart({
    super.key,
    required this.values,
    required this.currency,
    this.monthly = false,
  });

  final List<ExpenseBreakdown> values;
  final String currency;
  final bool monthly;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    if (values.isEmpty) return Text(t.noExpenses);
    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;
    final maxValue = values.fold<int>(
      1,
      (highest, point) => math.max(highest, point.amountMinor),
    );
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 22, 14, 10),
        child: Semantics(
          label: t.monthlySpending,
          value: values
              .map(
                (point) =>
                    '${point.label} ${money(context, point.amountMinor, currency)}',
              )
              .join(', '),
          child: SizedBox(
            height: 148,
            child: BarChart(
              duration: GarageTheme.motion(context),
              BarChartData(
                maxY: maxValue * 1.2,
                gridData: FlGridData(show: false),
                borderData: FlBorderData(show: false),
                barTouchData: BarTouchData(
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipItem: (group, _, rod, _) => BarTooltipItem(
                      money(context, rod.toY.round(), currency),
                      TextStyle(
                        color: theme.colorScheme.onPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(),
                  leftTitles: const AxisTitles(),
                  rightTitles: const AxisTitles(),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 26,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        if (index < 0 ||
                            index >= values.length ||
                            (values.length > 7 && index % 2 != 0)) {
                          return const SizedBox.shrink();
                        }
                        final item = values[index];
                        final stamp = DateTime.tryParse(
                          monthly ? '${item.key}-01' : item.key,
                        );
                        final label = stamp == null
                            ? item.label
                            : monthly
                            ? DateFormat.MMM(
                                Localizations.localeOf(context).toLanguageTag(),
                              ).format(stamp)
                            : '${stamp.day}';
                        return SideTitleWidget(
                          meta: meta,
                          child: Text(label, style: theme.textTheme.labelSmall),
                        );
                      },
                    ),
                  ),
                ),
                barGroups: [
                  for (final (index, point) in values.indexed)
                    BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          toY: point.amountMinor.toDouble(),
                          width: values.length > 8 ? 10 : 20,
                          color: accent,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(6),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
