import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/domain/garage_repository.dart';
import '../../../core/services/attachment_store.dart';
import '../../../core/services/preferences.dart';
import 'record_widgets.dart';

export 'expense_settings_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key, this.vehicleId, this.type});

  final String? vehicleId;
  final EntryKind? type;

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  static const _pageSize = 40;
  final _repository = GetIt.I<GarageRepository>();
  late final _vehicles = _repository.watchVehicles(includeArchived: true);
  Map<String, ExpenseCategory> _categories = {};
  StreamSubscription<List<ExpenseCategory>>? _categorySubscription;
  final _records = <Entry>[];
  late EntryKind? _type;
  late String? _vehicle;
  String? _category;
  String _search = '';
  String _reminderStatus = '';
  String _warrantyStatus = '';
  DateTimeRange? _range;
  Timer? _debounce;
  StreamSubscription<List<Entry>>? _subscription;
  Stream<GarageSnapshot>? _summary;
  int _revision = 0;
  bool _newestFirst = true;
  bool _firstPageLoading = true;
  bool _loadingMore = false;
  bool _more = false;
  bool _failed = false;
  bool _pageFailed = false;

  @override
  void initState() {
    super.initState();
    _type = widget.type;
    _vehicle = widget.vehicleId;
    _categorySubscription = _repository.watchCategories().listen((categories) {
      if (mounted) {
        setState(
          () => _categories = {
            for (final category in categories) category.id: category,
          },
        );
      }
    }, onError: (Object error, StackTrace stack) {});
    _watch();
  }

  @override
  void didUpdateWidget(covariant HistoryScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.vehicleId != oldWidget.vehicleId ||
        widget.type != oldWidget.type) {
      _vehicle = widget.vehicleId;
      _type = widget.type;
      _category = null;
      _range = null;
      _reminderStatus = '';
      _warrantyStatus = '';
      _watch();
    }
  }

  EntryFilter _filter({int offset = 0}) => EntryFilter(
    vehicleId: _vehicle,
    kinds: switch (_type) {
      null => null,
      EntryKind.expense => {
        EntryKind.expense,
        EntryKind.fuel,
        EntryKind.charging,
        EntryKind.service,
      },
      final kind => {kind},
    },
    categoryId: _category,
    completed: _type == EntryKind.reminder && _reminderStatus.isNotEmpty
        ? _reminderStatus == 'complete'
        : null,
    useDueDate: _type == EntryKind.reminder && _range != null,
    start: _range?.start,
    end: _range == null
        ? null
        : DateTime(_range!.end.year, _range!.end.month, _range!.end.day + 1),
    search: _search,
    newestFirst: _newestFirst,
    limit: _pageSize,
    offset: offset,
  );

  void _watch() {
    _revision++;
    unawaited(_subscription?.cancel());
    _firstPageLoading = true;
    _failed = false;
    _pageFailed = false;
    _more = false;
    _loadingMore = false;
    _records.clear();
    _summary = switch (_type) {
      EntryKind.expense ||
      EntryKind.fuel ||
      EntryKind.charging ||
      EntryKind.service => _repository.watchSummary(_filter()),
      _ => null,
    };
    _subscription = _repository
        .watchEntries(_filter())
        .listen(
          (page) {
            if (!mounted) return;
            setState(() {
              _revision++;
              _largerPageReset(page);
            });
          },
          onError: (Object error, StackTrace trace) {
            if (mounted) {
              setState(() {
                _firstPageLoading = false;
                _failed = true;
              });
            }
          },
        );
  }

  void _largerPageReset(List<Entry> page) {
    _records
      ..clear()
      ..addAll(page);
    _firstPageLoading = false;
    _loadingMore = false;
    _more = page.length == _pageSize;
  }

  Future<void> _loadMore() async {
    if (_loadingMore || !_more) return;
    setState(() {
      _loadingMore = true;
      _pageFailed = false;
    });
    final revision = _revision;
    try {
      final page = await _repository.pageEntries(
        _filter(offset: _records.length),
      );
      if (!mounted || revision != _revision) return;
      setState(() {
        _records.addAll(page);
        _more = page.length == _pageSize;
      });
    } on Exception {
      if (mounted && revision == _revision) {
        setState(() => _pageFailed = true);
      }
    } finally {
      if (mounted && revision == _revision) {
        setState(() => _loadingMore = false);
      }
    }
  }

  void _change(VoidCallback update) {
    setState(() {
      update();
      _watch();
    });
  }

  Future<void> _pickRange() async {
    final range = await showDateRangePicker(
      context: context,
      initialDateRange: _range,
      firstDate: DateTime(1900),
      lastDate: DateTime(2200, 12, 31),
    );
    if (range != null && mounted) _change(() => _range = range);
  }

  Future<void> _pickReminderDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _range?.start ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2200, 12, 31),
    );
    if (date != null && mounted) {
      _change(() => _range = DateTimeRange(start: date, end: date));
    }
  }

  void _setPeriod(String period) {
    final now = DateTime.now();
    final today = DateUtils.dateOnly(now);
    final start = switch (period) {
      'day' => today,
      'week' => DateTime(
        today.year,
        today.month,
        today.day - (today.weekday - DateTime.monday),
      ),
      'month' => DateTime(today.year, today.month),
      'year' => DateTime(today.year),
      _ => null,
    };
    final end = switch (period) {
      'week' => DateTime(start!.year, start.month, start.day + 6),
      'month' => DateTime(today.year, today.month + 1, 0),
      'year' => DateTime(today.year, 12, 31),
      _ => today,
    };
    _change(
      () =>
          _range = start == null ? null : DateTimeRange(start: start, end: end),
    );
  }

  Future<void> _add() async {
    if (_type != null) {
      await context.push(
        recordRoute(type: _type, vehicleId: _vehicle, add: true),
      );
      return;
    }
    final kind = await showModalBottomSheet<EntryKind>(
      context: context,
      builder: (context) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final kind in EntryKind.values)
              ListTile(
                leading: Icon(kind.icon),
                title: Text(context.recordText(kind.addLabel)),
                onTap: () => Navigator.pop(context, kind),
              ),
          ],
        ),
      ),
    );
    if (kind != null && mounted) {
      await context.push(
        recordRoute(type: kind, vehicleId: _vehicle, add: true),
      );
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    unawaited(_subscription?.cancel());
    unawaited(_categorySubscription?.cancel());
    super.dispose();
  }

  bool _visible(Entry entry, Map<String, Vehicle> vehicles) {
    if (entry.kind == EntryKind.reminder &&
        _reminderStatus.isNotEmpty &&
        _reminderStatus != 'complete') {
      final overdue = _overdue(entry, vehicles[entry.vehicleId]);
      return _reminderStatus == 'overdue' ? overdue : !overdue;
    }
    if (entry.kind == EntryKind.warranty && _warrantyStatus.isNotEmpty) {
      return _warrantyStatus == _warrantyState(entry);
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          context.recordText(
            widget.type?.plural ??
                (widget.vehicleId == null
                    ? 'Activity history'
                    : 'Vehicle history'),
          ),
        ),
        actions: [
          if (_type == EntryKind.expense)
            IconButton(
              tooltip: context.recordText('Expense settings'),
              icon: const Icon(Icons.tune),
              onPressed: () => context.push('/expense-settings'),
            ),
          if (_type == EntryKind.reminder)
            IconButton(
              tooltip: context.recordText('Reminder calendar'),
              icon: const Icon(Icons.calendar_month_outlined),
              onPressed: _pickReminderDate,
            ),
          IconButton(
            tooltip: context.recordText(
              _newestFirst ? 'Show oldest first' : 'Show newest first',
            ),
            onPressed: () => _change(() => _newestFirst = !_newestFirst),
            icon: Icon(_newestFirst ? Icons.south : Icons.north),
          ),
          IconButton(
            tooltip: context.recordText('Add record'),
            onPressed: _add,
            icon: const Icon(Icons.add_circle_outline),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: SafeArea(
        top: false,
        child: StreamBuilder<List<Vehicle>>(
          stream: _vehicles,
          builder: (context, snapshot) {
            final vehicles = {
              for (final vehicle in snapshot.data ?? <Vehicle>[])
                vehicle.id: vehicle,
            };
            final entries = _records
                .where((entry) => _visible(entry, vehicles))
                .toList();
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 780),
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(child: _filters(context, vehicles)),
                    if (_summary case final source?)
                      SliverToBoxAdapter(
                        child: _HistorySummary(stream: source, type: _type!),
                      ),
                    if (_firstPageLoading)
                      const SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(child: CircularProgressIndicator()),
                      )
                    else if (_failed)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: RecordEmpty(
                          icon: Icons.error_outline,
                          title: 'History unavailable',
                          description: 'The activity list could not be loaded.',
                          action: FilledButton(
                            onPressed: () => setState(_watch),
                            child: Text(context.recordText('Retry')),
                          ),
                        ),
                      )
                    else ...[
                      if (entries.isEmpty)
                        SliverToBoxAdapter(
                          child: RecordEmpty(
                            icon: _type?.icon ?? Icons.history,
                            title: 'No matching records',
                            description:
                                'Try a different filter or add a record.',
                            action: TextButton.icon(
                              onPressed: _add,
                              icon: const Icon(Icons.add),
                              label: Text(
                                context.recordText(
                                  _type?.addLabel ?? 'Add record',
                                ),
                              ),
                            ),
                          ),
                        ),
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                        sliver: SliverList.separated(
                          itemCount: entries.length,
                          itemBuilder: (context, index) => _ActivityTile(
                            entry: entries[index],
                            vehicle: vehicles[entries[index].vehicleId],
                            category: _categories[entries[index].categoryId],
                          ),
                          separatorBuilder: (_, _) => const Divider(height: 2),
                        ),
                      ),
                      if (_more)
                        SliverToBoxAdapter(
                          child: Center(
                            child: TextButton(
                              onPressed: _loadingMore ? null : _loadMore,
                              child: Text(
                                context.recordText(
                                  _loadingMore
                                      ? 'Loading'
                                      : _pageFailed
                                      ? 'Retry loading more'
                                      : 'Load more',
                                ),
                              ),
                            ),
                          ),
                        ),
                      const SliverToBoxAdapter(child: SizedBox(height: 24)),
                    ],
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _filters(BuildContext context, Map<String, Vehicle> vehicles) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            decoration: InputDecoration(
              labelText: context.recordText('Search records'),
              prefixIcon: const Icon(Icons.search),
            ),
            onChanged: (value) {
              _debounce?.cancel();
              _debounce = Timer(const Duration(milliseconds: 280), () {
                if (mounted) _change(() => _search = value.trim());
              });
            },
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 3,
            children: [
              _filterMenu<String>(
                icon: Icons.directions_car_outlined,
                label: vehicles[_vehicle]?.name ?? 'All vehicles',
                options: {
                  '': 'All vehicles',
                  for (final vehicle in vehicles.values)
                    vehicle.id: vehicle.name,
                },
                onSelected: (value) =>
                    _change(() => _vehicle = value.isEmpty ? null : value),
              ),
              if (widget.type == null)
                _filterMenu<String>(
                  icon: Icons.filter_list,
                  label: _type?.plural ?? 'All activities',
                  options: {
                    '': 'All activities',
                    for (final kind in EntryKind.values) kind.name: kind.plural,
                  },
                  onSelected: (value) => _change(() {
                    _type = EntryKind.values
                        .where((kind) => kind.name == value)
                        .firstOrNull;
                    _category = null;
                    _reminderStatus = '';
                    _warrantyStatus = '';
                  }),
                ),
              InputChip(
                avatar: const Icon(Icons.date_range_outlined),
                label: Text(
                  _range == null
                      ? context.recordText('Date range')
                      : '${formatRecordDate(context, _range!.start)} – ${formatRecordDate(context, _range!.end)}',
                ),
                onPressed: _pickRange,
                onDeleted: _range == null
                    ? null
                    : () => _change(() => _range = null),
              ),
              if (_type == EntryKind.expense) ...[
                _filterMenu<String>(
                  icon: Icons.today_outlined,
                  label: 'Period',
                  options: const {
                    '': 'All dates',
                    'day': 'Today',
                    'week': 'This week',
                    'month': 'This month',
                    'year': 'This year',
                  },
                  onSelected: _setPeriod,
                ),
                _filterMenu<String>(
                  icon: Icons.category_outlined,
                  label: _categories[_category]?.name ?? 'All categories',
                  options: {
                    '': 'All categories',
                    for (final category in _categories.values)
                      category.id: category.name,
                  },
                  onSelected: (value) =>
                      _change(() => _category = value.isEmpty ? null : value),
                ),
              ],
              if (_type == EntryKind.reminder)
                _statusMenu(_reminderStatus, const {
                  '': 'All statuses',
                  'upcoming': 'Upcoming',
                  'overdue': 'Overdue',
                  'complete': 'Completed',
                }, (value) => _change(() => _reminderStatus = value)),
              if (_type == EntryKind.warranty)
                _statusMenu(_warrantyStatus, const {
                  '': 'All statuses',
                  'active': 'Active',
                  'expiring': 'Expiring',
                  'expired': 'Expired',
                }, (value) => _change(() => _warrantyStatus = value)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statusMenu(
    String selected,
    Map<String, String> options,
    ValueChanged<String> setStatus,
  ) => _filterMenu<String>(
    icon: Icons.rule_outlined,
    label: options[selected]!,
    options: options,
    onSelected: setStatus,
  );

  Widget _filterMenu<T>({
    required IconData icon,
    required String label,
    required Map<T, String> options,
    required ValueChanged<T> onSelected,
  }) {
    return PopupMenuButton<T>(
      onSelected: onSelected,
      tooltip: context.recordText(label),
      itemBuilder: (context) => [
        for (final option in options.entries)
          PopupMenuItem<T>(
            value: option.key,
            child: Text(context.recordText(option.value)),
          ),
      ],
      child: IgnorePointer(
        child: ActionChip(
          avatar: Icon(icon),
          label: Text(context.recordText(label)),
          onPressed: () {},
        ),
      ),
    );
  }
}

class _HistorySummary extends StatelessWidget {
  const _HistorySummary({required this.stream, required this.type});

  final Stream<GarageSnapshot> stream;
  final EntryKind type;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<GarageSnapshot>(
      stream: stream,
      builder: (context, snapshot) {
        final summary = snapshot.data;
        if (summary == null ||
            summary.totals.isEmpty ||
            snapshot.connectionState == ConnectionState.waiting) {
          return const SizedBox.shrink();
        }
        final theme = Theme.of(context);
        final themeColors = theme.colorScheme;
        final preferences = GetIt.I<Preferences>();
        final locale = Localizations.localeOf(context).toLanguageTag();
        final decimal = NumberFormat.decimalPatternDigits(
          locale: locale,
          decimalDigits: 1,
        );
        final mileage = summary.fuelEfficiency;
        final mileageUnit = summary.fuelEfficiencyUnit == 'kg'
            ? 'km/kg'
            : preferences.efficiencyUnit;
        final displayedMileage = mileage == null
            ? null
            : mileageUnit == 'km/kg'
            ? preferences.toDisplayDistance(mileage)
            : preferences.toDisplayEfficiency(mileage);
        final mileageText = displayedMileage == null
            ? null
            : '${decimal.format(displayedMileage)} ${mileageUnit == 'km/kg' ? '${preferences.distanceUnit}/kg' : mileageUnit}';
        final energy = summary.energyEfficiency;
        return Container(
          margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: themeColors.surfaceContainer,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.recordText('Total spent'),
                style: theme.textTheme.labelMedium,
              ),
              const SizedBox(height: 4),
              Wrap(
                spacing: 12,
                runSpacing: 3,
                children: [
                  for (final total in summary.totals.entries)
                    Text(
                      formatRecordMoney(context, total.value, total.key),
                      style: theme.textTheme.titleMedium,
                    ),
                ],
              ),
              if (type == EntryKind.fuel && mileageText != null)
                Text(mileageText, style: theme.textTheme.bodyMedium),
              if (type == EntryKind.charging && energy != null)
                Text(
                  '${decimal.format(energy)} km/kWh',
                  style: theme.textTheme.bodyMedium,
                ),
            ],
          ),
        );
      },
    );
  }
}

class _ActivityTile extends StatelessWidget {
  const _ActivityTile({
    required this.entry,
    required this.vehicle,
    this.category,
  });

  final Entry entry;
  final Vehicle? vehicle;
  final ExpenseCategory? category;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final status = _entryStatus(context, entry, vehicle);
    final route = '/records/${Uri.encodeComponent(entry.id)}';
    final expenseCategory = entry.kind == EntryKind.expense ? category : null;
    final leading = CircleAvatar(
      backgroundColor:
          expenseCategory?.displayColor?.withValues(alpha: 0.3) ??
          _activityColor(context, entry.kind),
      foregroundColor: colors.onSurface,
      child: Icon(expenseCategory?.displayIcon ?? entry.kind.icon, size: 20),
    );
    final title = Text(
      context.recordText(entry.title.isEmpty ? entry.kind.label : entry.title),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
    final meta = Text(
      [
        context.recordText(expenseCategory?.name ?? entry.kind.label),
        formatRecordDate(
          context,
          entry.kind == EntryKind.reminder && !entry.completed
              ? entry.dueDate ?? entry.date
              : entry.date,
        ),
        if (vehicle != null) vehicle!.name,
        ?status,
      ].join(' · '),
    );
    final amount = entry.amountMinor;
    final cost = amount == null
        ? null
        : Text(
            formatRecordMoney(context, amount, entry.currency),
            style: Theme.of(context).textTheme.labelLarge,
          );

    return Dismissible(
      key: ValueKey(entry.id),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) async {
        await context.push('$route/edit');
        return false;
      },
      background: ColoredBox(
        color: colors.primaryContainer,
        child: Align(
          alignment: AlignmentDirectional.centerEnd,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Icon(Icons.edit_outlined, color: colors.onPrimaryContainer),
          ),
        ),
      ),
      child: entry.kind == EntryKind.service
          ? ExpansionTile(
              key: PageStorageKey(entry.id),
              expansionAnimationStyle: MediaQuery.disableAnimationsOf(context)
                  ? AnimationStyle.noAnimation
                  : null,
              tilePadding: EdgeInsets.zero,
              childrenPadding: const EdgeInsets.only(left: 48, bottom: 12),
              leading: leading,
              title: title,
              subtitle: meta,
              children: [
                if (entry.details['serviceCenter'] case final center?
                    when center.isNotEmpty)
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(center),
                  ),
                if (cost != null)
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: cost,
                  ),
                if (entry.notes.isNotEmpty)
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      entry.notes,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton(
                    onPressed: () => context.push(route),
                    child: Text(context.recordText('View record')),
                  ),
                ),
              ],
            )
          : ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 0,
                vertical: 4,
              ),
              leading: leading,
              title: title,
              subtitle: meta,
              trailing: cost ?? const Icon(Icons.chevron_right),
              onTap: () => context.push(route),
            ),
    );
  }
}

Color _activityColor(BuildContext context, EntryKind kind) {
  final colors = Theme.of(context).colorScheme;
  return switch (kind) {
    EntryKind.fuel ||
    EntryKind.charging => colors.primaryContainer.withValues(alpha: 0.48),
    EntryKind.expense ||
    EntryKind.service => colors.secondaryContainer.withValues(alpha: 0.65),
    EntryKind.reminder ||
    EntryKind.warranty => colors.tertiaryContainer.withValues(alpha: 0.55),
    EntryKind.document || EntryKind.odometer => colors.surfaceContainerHigh,
  };
}

bool _overdue(Entry entry, Vehicle? vehicle) {
  final today = DateUtils.dateOnly(DateTime.now());
  final dueDate = entry.dueDate;
  final dueOdometer = entry.dueOdometer;
  return !entry.completed &&
      ((dueDate != null &&
              DateUtils.dateOnly(dueDate.toLocal()).isBefore(today)) ||
          (dueOdometer != null &&
              vehicle != null &&
              vehicle.currentOdometer >= dueOdometer));
}

String _warrantyState(Entry entry) {
  final today = DateUtils.dateOnly(DateTime.now());
  final due = entry.dueDate;
  if (due == null) return '';
  final expiry = DateUtils.dateOnly(due.toLocal());
  if (expiry.isBefore(today)) return 'expired';
  return expiry.isAfter(DateTime(today.year, today.month, today.day + 30))
      ? 'active'
      : 'expiring';
}

String? _entryStatus(BuildContext context, Entry entry, Vehicle? vehicle) {
  if (entry.kind == EntryKind.reminder) {
    return context.recordText(
      entry.completed
          ? 'Completed'
          : _overdue(entry, vehicle)
          ? 'Overdue'
          : 'Upcoming',
    );
  }
  if (entry.kind == EntryKind.warranty) {
    return switch (_warrantyState(entry)) {
      'active' => context.recordText('Active'),
      'expiring' => context.recordText('Expiring'),
      'expired' => context.recordText('Expired'),
      _ => null,
    };
  }
  return null;
}

class RecordDetailScreen extends StatefulWidget {
  const RecordDetailScreen({super.key, required this.recordId});

  final String recordId;

  @override
  State<RecordDetailScreen> createState() => _RecordDetailScreenState();
}

class _RecordDetailScreenState extends State<RecordDetailScreen> {
  final _repository = GetIt.I<GarageRepository>();
  final _preferences = GetIt.I<Preferences>();
  late Future<(Entry?, Vehicle?)> _record = _load();
  bool _busy = false;

  Future<(Entry?, Vehicle?)> _load() async {
    final entry = await _repository.getEntry(widget.recordId);
    final vehicleId = entry?.vehicleId;
    final vehicle = vehicleId == null
        ? null
        : await _repository.getVehicle(vehicleId);
    return (entry, vehicle);
  }

  void _refresh() => setState(() => _record = _load());

  Future<void> _edit() async {
    await context.push('/records/${Uri.encodeComponent(widget.recordId)}/edit');
    if (mounted) _refresh();
  }

  Future<void> _delete(Entry entry) async {
    final confirmed = await confirmRecordAction(
      context,
      title: 'Delete this record?',
      message: 'This permanently removes the record and attachments used only by it.',
      action: 'Delete',
    );
    if (!confirmed || !mounted) return;
    await _mutate(() async {
      await _repository.deleteEntry(entry.id);
      if (GetIt.I.isRegistered<AttachmentStore>()) {
        final store = GetIt.I<AttachmentStore>();
        for (final path in [
          entry.attachmentPath,
          entry.details['receiptPath'],
          entry.details['warrantyPath'],
        ].nonNulls.toSet()) {
          try {
            await store.deleteIfUnreferenced(path, _repository);
          } on Exception {
            // The data change is already committed.
          }
        }
      }
      if (mounted) {
        if (context.canPop()) {
          context.pop();
        } else {
          context.go(recordRoute(type: entry.kind, vehicleId: entry.vehicleId));
        }
      }
    });
  }

  Future<void> _mutate(Future<void> Function() change) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await change();
      if (mounted) _refresh();
    } on GarageValidationException catch (error) {
      if (mounted) showRecordMessage(context, error.message);
    } on Exception {
      if (mounted) {
        showRecordMessage(context, 'Could not update this record. Try again.');
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _snooze(Entry entry) async {
    final days = await showModalBottomSheet<int>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final days in [1, 3, 7])
              ListTile(
                leading: const Icon(Icons.snooze_outlined),
                title: Text(
                  days == 1
                      ? context.recordText('Tomorrow')
                      : '$days ${context.recordText('days')}',
                ),
                onTap: () => Navigator.pop(context, days),
              ),
          ],
        ),
      ),
    );
    if (days == null || !mounted) return;
    final now = DateTime.now();
    final snooze = DateTime(now.year, now.month, now.day + days, 9);
    await _mutate(
      () => _repository.saveEntry(
        entry.copyWith(
          details: {...entry.details, 'snoozedUntil': snooze.toIso8601String()},
        ),
      ),
    );
  }

  Future<void> _openAttachment(String path, {BuildContext? anchor}) async {
    try {
      final store = GetIt.I<AttachmentStore>();
      if (anchor == null) {
        await store.open(path);
      } else {
        final box = anchor.findRenderObject() as RenderBox?;
        await store.share(
          path,
          sharePositionOrigin: box == null
              ? null
              : box.localToGlobal(Offset.zero) & box.size,
        );
      }
    } on Exception {
      if (mounted) {
        showRecordMessage(
          context,
          'Could not open the file. It may have been moved or removed.',
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<(Entry?, Vehicle?)>(
      future: _record,
      builder: (context, snapshot) {
        final entry = snapshot.data?.$1;
        final vehicle = snapshot.data?.$2;
        if (entry == null) {
          return Scaffold(
            appBar: AppBar(title: Text(context.recordText('Record'))),
            body: snapshot.connectionState == ConnectionState.waiting
                ? const Center(child: CircularProgressIndicator())
                : RecordEmpty(
                    icon: Icons.receipt_long_outlined,
                    title: 'Record unavailable',
                    description: 'The record could not be opened.',
                    action: TextButton(
                      onPressed: _refresh,
                      child: Text(context.recordText('Retry')),
                    ),
                  ),
          );
        }
        final colors = Theme.of(context).colorScheme;
        final status = _entryStatus(context, entry, vehicle);
        final amount = entry.amountMinor;
        return Scaffold(
          appBar: AppBar(
            title: Text(context.recordText(entry.kind.label)),
            actions: [
              IconButton(
                tooltip: context.recordText('Edit'),
                icon: const Icon(Icons.edit_outlined),
                onPressed: _busy ? null : _edit,
              ),
              IconButton(
                tooltip: context.recordText('Delete'),
                icon: const Icon(Icons.delete_outline),
                onPressed: _busy ? null : () => _delete(entry),
              ),
            ],
          ),
          body: SafeArea(
            top: false,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          backgroundColor: _activityColor(context, entry.kind),
                          foregroundColor: colors.onSurface,
                          child: Icon(entry.kind.icon),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            context.recordText(entry.title),
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    if (amount != null)
                      Text(
                        formatRecordMoney(context, amount, entry.currency),
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                    if (status != null)
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Chip(label: Text(status)),
                      ),
                    if (vehicle != null) _detail('Vehicle', vehicle.name),
                    _detail('Date', formatRecordDate(context, entry.date)),
                    if (entry.odometer case final reading?)
                      _detail(
                        'Odometer',
                        '${_distance(reading)} ${_preferences.distanceUnit}',
                      ),
                    if (entry.quantity case final quantity?)
                      _detail(
                        entry.kind == EntryKind.charging
                            ? 'Energy consumed'
                            : 'Quantity',
                        _quantity(entry, quantity),
                      ),
                    if (entry.quantity case final quantity?
                        when quantity > 0 && amount != null)
                      _detail(
                        'Price per unit',
                        _unitPrice(entry, amount, quantity),
                      ),
                    if (entry.kind == EntryKind.fuel)
                      _detail(
                        'Refill',
                        context.recordText(
                          entry.full ? 'Full tank' : 'Partial refill',
                        ),
                      ),
                    if (entry.kind == EntryKind.fuel && entry.missed)
                      _detail('Missed a refill', context.recordText('Yes')),
                    if (entry.kind == EntryKind.charging && entry.missed)
                      _detail('Missed a charge', context.recordText('Yes')),
                    if (entry.reset)
                      _detail(
                        'Odometer reset or replacement',
                        context.recordText('Yes'),
                      ),
                    if (entry.dueDate case final date?)
                      _detail(
                        entry.kind == EntryKind.warranty ||
                                entry.kind == EntryKind.document
                            ? 'Expiry date'
                            : 'Due date',
                        formatRecordDate(context, date),
                      ),
                    if (entry.dueOdometer case final reading?)
                      _detail(
                        'Due odometer',
                        '${_distance(reading)} ${_preferences.distanceUnit}',
                      ),
                    for (final field in _detailLabels.entries)
                      if (entry.details[field.key] case final value?
                          when value.isNotEmpty)
                        _detail(
                          field.value,
                          _formatDetail(entry, field.key, value),
                        ),
                    if (entry.notes.isNotEmpty) _detail('Notes', entry.notes),
                    if (entry.attachmentPath case final path?)
                      _attachment(
                        entry.kind == EntryKind.document
                            ? 'Document file'
                            : entry.kind == EntryKind.warranty
                            ? 'Warranty certificate'
                            : 'Receipt or invoice',
                        path,
                      ),
                    if ((entry.details['receiptPath'] ??
                            entry.details['warrantyPath'])
                        case final path?)
                      _attachment('Purchase receipt', path),
                    for (final link in {
                      'relatedService': 'Related service',
                      'relatedDocument': 'Related document',
                      'sourceId': 'Source record',
                    }.entries)
                      if (entry.details[link.key] case final id?)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.link),
                          title: Text(context.recordText(link.value)),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => context.push(
                            '/records/${Uri.encodeComponent(id)}',
                          ),
                        ),
                    if (entry.kind == EntryKind.reminder &&
                        !entry.completed) ...[
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 10,
                        runSpacing: 8,
                        children: [
                          FilledButton.icon(
                            onPressed: _busy
                                ? null
                                : () => _mutate(
                                    () =>
                                        _repository.completeReminder(entry.id),
                                  ),
                            icon: const Icon(Icons.check),
                            label: Text(context.recordText('Mark complete')),
                          ),
                          OutlinedButton.icon(
                            onPressed: _busy || entry.dueDate == null
                                ? null
                                : () => _snooze(entry),
                            icon: const Icon(Icons.snooze_outlined),
                            label: Text(context.recordText('Snooze')),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _detail(String label, String value) => ListTile(
    contentPadding: EdgeInsets.zero,
    dense: true,
    title: Text(context.recordText(label)),
    subtitle: Text(value),
  );

  Widget _attachment(String label, String path) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: const Icon(Icons.attach_file_outlined),
    title: Text(context.recordText(label)),
    subtitle: Text(context.recordText('Open')),
    onTap: () => _openAttachment(path),
    trailing: Builder(
      builder: (anchor) => IconButton(
        tooltip: context.recordText('Share'),
        icon: const Icon(Icons.share_outlined),
        onPressed: () => _openAttachment(path, anchor: anchor),
      ),
    ),
  );

  String _distance(double km) => NumberFormat.decimalPatternDigits(
    locale: Localizations.localeOf(context).toLanguageTag(),
    decimalDigits: 1,
  ).format(_preferences.toDisplayDistance(km));

  String _quantity(Entry entry, double quantity) {
    final litres =
        entry.kind == EntryKind.fuel && entry.details['fuelType'] != 'cng';
    final display = litres ? _preferences.toDisplayFuel(quantity) : quantity;
    final unit = entry.kind == EntryKind.charging
        ? 'kWh'
        : litres
        ? _preferences.fuelUnit
        : 'kg';
    return '${NumberFormat.compact(locale: Localizations.localeOf(context).toLanguageTag()).format(display)} $unit';
  }

  String _unitPrice(Entry entry, int amount, double quantity) {
    final litres =
        entry.kind == EntryKind.fuel && entry.details['fuelType'] != 'cng';
    final displayedQuantity = litres
        ? _preferences.toDisplayFuel(quantity)
        : quantity;
    final unit = entry.kind == EntryKind.charging
        ? 'kWh'
        : litres
        ? _preferences.fuelUnit
        : 'kg';
    return '${formatRecordMoney(context, (amount / displayedQuantity).round(), entry.currency)} / $unit';
  }

  String _formatDetail(Entry entry, String key, String value) {
    if (key == 'snoozedUntil' || key == 'issueDate') {
      final date = DateTime.tryParse(value);
      return date == null ? value : formatRecordDate(context, date);
    }
    if (key == 'labourMinor' || key == 'partsMinor') {
      final minor = int.tryParse(value);
      return minor == null
          ? value
          : formatRecordMoney(context, minor, entry.currency);
    }
    if (key == 'batteryBefore' || key == 'batteryAfter') return '$value%';
    if (key == 'durationMinutes') return '$value min';
    if (key == 'repeatDays' || key == 'offsets') {
      return '$value ${context.recordText('days')}';
    }
    if (key == 'warrantyMonths') {
      return '$value ${context.recordText('months')}';
    }
    return context.recordText(value);
  }
}

const _detailLabels = {
  'station': 'Fuel station',
  'fuelType': 'Fuel type',
  'location': 'Charging location',
  'chargeType': 'Charging type',
  'batteryBefore': 'Battery before charging',
  'batteryAfter': 'Battery after charging',
  'durationMinutes': 'Charging duration',
  'paymentMethod': 'Payment method',
  'vendor': 'Vendor',
  'serviceCenter': 'Service centre',
  'serviceCategory': 'Service category',
  'labourMinor': 'Labour cost',
  'partsMinor': 'Parts cost',
  'replacedParts': 'Replaced parts',
  'reminderType': 'Reminder type',
  'priority': 'Priority',
  'repeatDays': 'Repeat interval',
  'offsets': 'Notification offsets',
  'snoozedUntil': 'Snoozed until',
  'documentType': 'Document type',
  'documentNumber': 'Document number',
  'issueDate': 'Issue date',
  'fileType': 'File type',
  'warrantyType': 'Warranty type',
  'manufacturer': 'Manufacturer',
  'serialNumber': 'Serial number',
  'warrantyMonths': 'Warranty duration',
};
