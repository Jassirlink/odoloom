import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../app/garage_cubit.dart';
import '../../core/domain/garage_repository.dart';
import '../../core/localization/generated/app_localizations.dart';
import '../../core/services/preferences.dart';
import '../../core/theme/midnight_garage.dart';
import '../dashboard/dashboard_screen.dart';
import 'metric_format.dart';

enum _Period { week, month, previousMonth, year, previousYear, custom }

class InsightsScreen extends StatefulWidget {
  const InsightsScreen({
    super.key,
    required this.repository,
    required this.preferences,
    this.vehicleId,
  });

  final GarageRepository repository;
  final Preferences preferences;
  final String? vehicleId;

  @override
  State<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends State<InsightsScreen> {
  _Period _period = _Period.month;
  late String? _vehicleId = widget.vehicleId;
  String? _currency;
  DateTimeRange? _custom;
  EntryFilter? _requested;
  Stream<GarageSnapshot>? _data;
  Stream<Budget?>? _budget;
  (String?, String)? _budgetScope;

  @override
  void didUpdateWidget(InsightsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.vehicleId != widget.vehicleId) _vehicleId = widget.vehicleId;
  }

  DateTimeRange _range() {
    final now = DateTime.now();
    final day = DateTime(now.year, now.month, now.day);
    final (start, end) = switch (_period) {
      _Period.week => (
        DateTime(day.year, day.month, day.day - day.weekday + 1),
        DateTime(day.year, day.month, day.day + 8 - day.weekday),
      ),
      _Period.month => (
        DateTime(now.year, now.month),
        DateTime(now.year, now.month + 1),
      ),
      _Period.previousMonth => (
        DateTime(now.year, now.month - 1),
        DateTime(now.year, now.month),
      ),
      _Period.year => (DateTime(now.year), DateTime(now.year + 1)),
      _Period.previousYear => (DateTime(now.year - 1), DateTime(now.year)),
      _Period.custom => (
        _custom!.start,
        DateTime(_custom!.end.year, _custom!.end.month, _custom!.end.day + 1),
      ),
    };
    return DateTimeRange(start: start, end: end);
  }

  Future<void> _selectPeriod(_Period period) async {
    if (period != _Period.custom) {
      setState(() => _period = period);
      return;
    }
    final now = DateTime.now();
    final result = await showDateRangePicker(
      context: context,
      firstDate: DateTime(1900),
      lastDate: DateTime(now.year + 20),
      initialDateRange: _custom,
    );
    if (result != null && mounted) {
      setState(() {
        _custom = result;
        _period = period;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final vehicles = context.select<GarageCubit, List<Vehicle>>(
      (cubit) => cubit.state.vehicles,
    );
    final selected = vehicles.any((vehicle) => vehicle.id == _vehicleId)
        ? _vehicleId
        : null;
    final range = _range();
    final requested = _requested;
    final defaultCurrency = _currency ?? widget.preferences.currency;
    if (requested == null ||
        requested.vehicleId != selected ||
        requested.start != range.start ||
        requested.end != range.end) {
      _requested = EntryFilter(
        vehicleId: selected,
        start: range.start,
        end: range.end,
      );
      _data = widget.repository.watchSummary(_requested!);
    }
    final labels = {
      _Period.week: t.thisWeek,
      _Period.month: t.thisMonth,
      _Period.previousMonth: t.lastMonth,
      _Period.year: t.thisYear,
      _Period.previousYear: t.lastYear,
      _Period.custom: t.customRange,
    };
    return Scaffold(
      appBar: AppBar(
        title: Text(t.insights),
        actions: [
          IconButton(
            tooltip: t.reports,
            onPressed: () => context.push(
              selected == null
                  ? '/reports'
                  : '/reports?vehicle=${Uri.encodeQueryComponent(selected)}',
            ),
            icon: const Icon(Icons.picture_as_pdf_outlined),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 850),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 30),
            children: [
              Wrap(
                spacing: 9,
                runSpacing: 8,
                children: [
                  PopupMenuButton<_Period>(
                    tooltip: t.dateRange,
                    onSelected: _selectPeriod,
                    itemBuilder: (_) => [
                      for (final e in labels.entries)
                        PopupMenuItem(value: e.key, child: Text(e.value)),
                    ],
                    child: Chip(
                      avatar: const Icon(Icons.date_range_outlined, size: 18),
                      label: Text(labels[_period]!),
                    ),
                  ),
                  PopupMenuButton<String>(
                    tooltip: t.garage,
                    onSelected: (id) =>
                        setState(() => _vehicleId = id.isEmpty ? null : id),
                    itemBuilder: (_) => [
                      PopupMenuItem(value: '', child: Text(t.allVehicles)),
                      for (final vehicle in vehicles)
                        PopupMenuItem(
                          value: vehicle.id,
                          child: Text(vehicle.name),
                        ),
                    ],
                    child: Chip(
                      avatar: const Icon(
                        Icons.directions_car_outlined,
                        size: 18,
                      ),
                      label: Text(
                        vehicles
                                .where((v) => v.id == selected)
                                .firstOrNull
                                ?.name ??
                            t.allVehicles,
                      ),
                    ),
                  ),
                ],
              ),
              if (_period == _Period.custom)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    '${dateText(context, _custom!.start, widget.preferences)} – ${dateText(context, _custom!.end, widget.preferences)}',
                  ),
                ),
              const SizedBox(height: 18),
              StreamBuilder<GarageSnapshot>(
                stream: _data,
                builder: (context, snapshot) {
                  if (snapshot.hasError) return Text(t.loadError);
                  if (!snapshot.hasData ||
                      snapshot.connectionState == ConnectionState.waiting) {
                    return const LinearProgressIndicator();
                  }
                  final data = snapshot.data!;
                  final currency = data.totals.containsKey(defaultCurrency)
                      ? defaultCurrency
                      : data.totals.keys.firstOrNull ?? defaultCurrency;
                  if (_period == _Period.month &&
                      _budgetScope != (selected, currency)) {
                    _budgetScope = (selected, currency);
                    _budget = widget.repository.watchBudget(selected, currency);
                  }
                  return AnimatedSwitcher(
                    duration: GarageTheme.motion(context),
                    child: _Metrics(
                      key: ValueKey((
                        selected,
                        range.start,
                        range.end,
                        currency,
                      )),
                      data: data,
                      preferences: widget.preferences,
                      currency: currency,
                      selectCurrency: (value) =>
                          setState(() => _currency = value),
                      budget: _period == _Period.month ? _budget : null,
                      range: range,
                      allVehicles: selected == null,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Metrics extends StatelessWidget {
  const _Metrics({
    super.key,
    required this.data,
    required this.preferences,
    required this.currency,
    required this.selectCurrency,
    required this.budget,
    required this.range,
    required this.allVehicles,
  });

  final GarageSnapshot data;
  final Preferences preferences;
  final String currency;
  final ValueChanged<String> selectCurrency;
  final Stream<Budget?>? budget;
  final DateTimeRange range;
  final bool allVehicles;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final total = data.totals[currency];
    final perKm = data.costPerKilometre[currency];
    final categories =
        data.categoryTotals.where((item) => item.currency == currency).toList()
          ..sort((a, b) => b.amountMinor.compareTo(a.amountMinor));
    final comparisons =
        data.vehicleTotals.where((item) => item.currency == currency).toList()
          ..sort((a, b) => b.amountMinor.compareTo(a.amountMinor));
    final sources = data.kindTotals
        .where((item) => item.currency == currency)
        .toList();
    final consumption = data.consumption.where(
      (item) => item.currency == currency,
    );
    final monthly = range.end.difference(range.start).inDays > 35;
    final spending = (monthly ? data.monthlyTotals : data.dailyTotals)
        .where((item) => item.currency == currency)
        .toList();
    final last = range.end.subtract(const Duration(seconds: 1));
    final months =
        (last.year - range.start.year) * 12 +
        last.month -
        range.start.month +
        1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(t.ownershipCosts, style: theme.textTheme.headlineSmall),
        if (data.totals.length > 1)
          Wrap(
            spacing: 8,
            children: [
              for (final code in data.totals.keys)
                ChoiceChip(
                  label: Text(code),
                  selected: currency == code,
                  onSelected: (_) => selectCurrency(code),
                ),
            ],
          ),
        const SizedBox(height: 11),
        MetricTile(
          icon: Icons.payments_outlined,
          title: t.totalExpenses,
          value: total == null ? null : money(context, total, currency),
        ),
        if (monthly)
          MetricTile(
            icon: Icons.calendar_month_outlined,
            title: t.averageMonthly,
            value: total == null
                ? null
                : money(context, (total / months).round(), currency),
          ),
        MetricTile(
          icon: Icons.route_outlined,
          title: t.distance,
          value: data.distance == null
              ? null
              : distanceText(context, data.distance!, preferences),
        ),
        MetricTile(
          icon: Icons.trending_up_outlined,
          title: t.costPerDistance,
          value: perKm == null
              ? null
              : '${money(context, (perKm * preferences.fromDisplayDistance(1)).round(), currency)}/${preferences.distanceUnit}',
        ),
        MetricTile(
          icon: Icons.build_outlined,
          title: t.serviceCount,
          value: data.serviceCount.toString(),
        ),
        if (budget != null)
          StreamBuilder<Budget?>(
            stream: budget,
            builder: (context, snapshot) {
              final cap = snapshot.data?.amountMinor ?? 0;
              if (cap <= 0) return const SizedBox.shrink();
              final used = total ?? 0;
              final progress = (used / cap).clamp(0.0, 1.0);
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(t.budgetUse, style: theme.textTheme.titleMedium),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: progress,
                        color: used > cap ? theme.colorScheme.error : null,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${money(context, used, currency)} / ${money(context, cap, currency)}',
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        const SizedBox(height: 22),
        Text(t.recentSpending, style: theme.textTheme.titleLarge),
        const SizedBox(height: 10),
        SpendingChart(values: spending, currency: currency, monthly: monthly),
        if (sources.any((item) => item.amountMinor > 0)) ...[
          const SizedBox(height: 22),
          Text(t.byRecordType, style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          _Breakdown(items: sources, currency: currency, stacked: true),
        ],
        if (categories.isNotEmpty) ...[
          const SizedBox(height: 22),
          Text(t.byCategory, style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          _Breakdown(items: categories, currency: currency),
        ],
        if (allVehicles && comparisons.isNotEmpty) ...[
          const SizedBox(height: 22),
          Text(t.byVehicle, style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          _Breakdown(items: comparisons, currency: currency),
        ],
        const SizedBox(height: 22),
        Text(t.stats, style: theme.textTheme.titleLarge),
        const SizedBox(height: 10),
        EfficiencyGauge(
          title: t.fuelEfficiency,
          value: data.fuelEfficiency,
          unit: data.fuelEfficiencyUnit,
          preferences: preferences,
        ),
        EfficiencyGauge(
          title: t.energyEfficiency,
          value: data.energyEfficiency,
          unit: 'kWh',
          preferences: preferences,
        ),
        _Trend(
          title: t.fuelTrend,
          intervals: data.fuelIntervals,
          preferences: preferences,
        ),
        _Trend(
          title: t.energyTrend,
          intervals: data.energyIntervals,
          preferences: preferences,
        ),
        if (consumption.isNotEmpty) ...[
          const SizedBox(height: 18),
          Text(t.fuelAndEnergy, style: theme.textTheme.titleLarge),
          for (final item in consumption)
            _ConsumptionTile(item: item, preferences: preferences),
        ],
      ],
    );
  }
}

class _Breakdown extends StatelessWidget {
  const _Breakdown({
    required this.items,
    required this.currency,
    this.stacked = false,
  });
  final List<ExpenseBreakdown> items;
  final String currency;
  final bool stacked;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final displayed = items.where((item) => item.amountMinor > 0).toList();
    final palette = [
      colors.primary,
      colors.secondary,
      colors.tertiary,
      const Color(0xFFE9A663),
      const Color(0xFF65AEA1),
      const Color(0xFFAEA3D1),
    ];
    if (displayed.isEmpty) return const SizedBox.shrink();
    final total = displayed.fold(0, (sum, point) => sum + point.amountMinor);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (stacked)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: ColoredBox(
                    color: colors.outline,
                    child: SizedBox(
                      height: 16,
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: 1),
                        duration: GarageTheme.motion(context),
                        builder: (_, value, child) => Transform.scale(
                          scaleX: value,
                          alignment: Alignment.centerLeft,
                          child: child,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (final (i, item) in displayed.indexed)
                              Expanded(
                                flex: math.max(
                                  1,
                                  (1000 * item.amountMinor / total).round(),
                                ),
                                child: ColoredBox(
                                  color: palette[i % palette.length],
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              )
            else
              SizedBox(
                height: 142,
                child: ExcludeSemantics(
                  child: PieChart(
                    PieChartData(
                      centerSpaceRadius: 44,
                      sectionsSpace: 3,
                      pieTouchData: PieTouchData(enabled: false),
                      sections: [
                        for (final (i, item) in displayed.indexed)
                          PieChartSectionData(
                            value: item.amountMinor.toDouble(),
                            color: palette[i % palette.length],
                            showTitle: false,
                            radius: 21,
                          ),
                      ],
                    ),
                    duration: GarageTheme.motion(context),
                  ),
                ),
              ),
            for (final (i, item) in displayed.indexed)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Row(
                  children: [
                    Icon(
                      Icons.circle,
                      size: 10,
                      color: palette[i % palette.length],
                    ),
                    const SizedBox(width: 8),
                    Expanded(child: Text(item.label)),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        '${money(context, item.amountMinor, currency)} · ${(item.amountMinor * 100 / total).round()}%',
                        textAlign: TextAlign.end,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ConsumptionTile extends StatelessWidget {
  const _ConsumptionTile({required this.item, required this.preferences});

  final ConsumptionTotal item;
  final Preferences preferences;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final volume = item.unit == 'L';
    final unit = volume ? preferences.fuelUnit : item.unit;
    final quantity = volume
        ? preferences.toDisplayFuel(item.quantity)
        : item.quantity;
    final total = money(context, item.amountMinor, item.currency);
    final perUnit = money(
      context,
      (item.amountMinor / quantity).round(),
      item.currency,
    );
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(
        item.fuel == FuelType.electric
            ? Icons.bolt_rounded
            : Icons.local_gas_station_outlined,
      ),
      title: Text('${item.fuel.label} · ${decimal(context, quantity)} $unit'),
      subtitle: Text('$total · ${t.averageUnitPrice} $perUnit/$unit'),
    );
  }
}

class _Trend extends StatelessWidget {
  const _Trend({
    required this.title,
    required this.intervals,
    required this.preferences,
  });
  final String title;
  final List<EfficiencyInterval> intervals;
  final Preferences preferences;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lines = <(String, String), List<EfficiencyInterval>>{};
    for (final interval in intervals) {
      lines
          .putIfAbsent((interval.vehicleId, interval.unit), () => [])
          .add(interval);
    }
    final distinctUnits = lines.keys.map((key) => key.$2).toSet();
    final groups = lines.values.where((line) => line.length >= 2).toList();
    if (groups.isEmpty || distinctUnits.length != 1) {
      return const SizedBox.shrink();
    }
    final points = [for (final group in groups) ...group];
    final begin = points
        .map((point) => point.date.millisecondsSinceEpoch)
        .reduce(math.min);
    final unit = distinctUnits.single;
    final caption = efficiencyLabel(unit, preferences);
    final palette = [
      theme.colorScheme.primary,
      theme.colorScheme.secondary,
      theme.colorScheme.tertiary,
    ];
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.titleMedium),
              Text(caption),
              const SizedBox(height: 12),
              SizedBox(
                height: 145,
                child: LineChart(
                  LineChartData(
                    minY: 0,
                    gridData: FlGridData(show: true, drawVerticalLine: false),
                    borderData: FlBorderData(show: false),
                    titlesData: const FlTitlesData(
                      topTitles: AxisTitles(),
                      bottomTitles: AxisTitles(),
                      rightTitles: AxisTitles(),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 32,
                        ),
                      ),
                    ),
                    lineBarsData: [
                      for (final (i, group) in groups.indexed)
                        LineChartBarData(
                          color: palette[i % palette.length],
                          barWidth: 2,
                          dotData: const FlDotData(show: true),
                          spots: [
                            for (final point in group)
                              FlSpot(
                                (point.date.millisecondsSinceEpoch - begin) /
                                    Duration.millisecondsPerDay,
                                convertedEfficiency(
                                  point.efficiency,
                                  point.unit,
                                  preferences,
                                ),
                              ),
                          ],
                        ),
                    ],
                  ),
                  duration: GarageTheme.motion(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
