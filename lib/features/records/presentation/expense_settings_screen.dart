import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:uuid/uuid.dart';

import '../../../core/domain/garage_repository.dart';
import '../../../core/services/preferences.dart';
import 'record_widgets.dart';

class ExpenseSettingsScreen extends StatefulWidget {
  const ExpenseSettingsScreen({super.key});

  @override
  State<ExpenseSettingsScreen> createState() => _ExpenseSettingsScreenState();
}

class _ExpenseSettingsScreenState extends State<ExpenseSettingsScreen> {
  final _repository = GetIt.I<GarageRepository>();
  final _preferences = GetIt.I<Preferences>();
  late final _categoryStream = _repository.watchCategories();
  late final _vehicleStream = _repository.watchVehicles();
  late final _templateStream = _repository.watchRecurringExpenses();
  bool _busy = false;

  Future<void> _change(Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
      if (mounted) showRecordMessage(context, 'Saved');
    } on GarageValidationException catch (error) {
      if (mounted) showRecordMessage(context, error.message);
    } on Exception {
      if (mounted) {
        showRecordMessage(
          context,
          'Could not save expense settings. Try again.',
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _editCategory([ExpenseCategory? original]) async {
    final item = await showDialog<ExpenseCategory>(
      context: context,
      builder: (context) => _CategoryDialog(original: original),
    );
    if (item != null && mounted) {
      await _change(() => _repository.saveCategory(item));
    }
  }

  Future<void> _deleteCategory(ExpenseCategory category) async {
    final allowed = await confirmRecordAction(
      context,
      title: 'Delete this category?',
      message:
          'Categories in use are kept so their existing records stay linked.',
      action: 'Delete',
    );
    if (allowed && mounted) {
      await _change(() => _repository.deleteCategory(category.id));
    }
  }

  Future<void> _editTemplate(
    List<Vehicle> vehicles,
    List<ExpenseCategory> categories, [
    RecurringExpense? original,
  ]) async {
    if (vehicles.isEmpty || categories.isEmpty) {
      showRecordMessage(
        context,
        'Add a vehicle and choose a category to create a template.',
      );
      return;
    }
    final template = await showDialog<RecurringExpense>(
      context: context,
      builder: (context) => _RecurringDialog(
        vehicles: vehicles,
        categories: categories,
        currency: _preferences.currency,
        original: original,
      ),
    );
    if (template != null && mounted) {
      await _change(() => _repository.saveRecurringExpense(template));
    }
  }

  Future<void> _deleteTemplate(RecurringExpense item) async {
    final allowed = await confirmRecordAction(
      context,
      title: 'Delete this template?',
      message: 'Expenses already recorded from this template are kept.',
      action: 'Delete',
    );
    if (allowed && mounted) {
      await _change(() => _repository.deleteRecurringExpense(item.id));
    }
  }

  Future<void> _recordTemplate(RecurringExpense item) async {
    final date = formatRecordDate(context, item.nextDue);
    final confirmed = await confirmRecordAction(
      context,
      title: 'Record this expense?',
      message: '${context.recordText('Scheduled date')} · $date',
      action: 'Record expense',
    );
    if (confirmed && mounted) {
      await _change(() => _repository.recordRecurringExpense(item.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return RecordFormLayout(
      title: 'Expense settings',
      children: [
        if (_busy) const LinearProgressIndicator(),
        StreamBuilder<List<Vehicle>>(
          stream: _vehicleStream,
          builder: (context, vehicleSnapshot) {
            final vehicles = vehicleSnapshot.data ?? [];
            return StreamBuilder<List<ExpenseCategory>>(
              stream: _categoryStream,
              builder: (context, categorySnapshot) {
                if (vehicleSnapshot.hasError || categorySnapshot.hasError) {
                  return const RecordEmpty(
                    icon: Icons.error_outline,
                    title: 'Expense settings unavailable',
                    description: 'Close and reopen this page to retry.',
                  );
                }
                if (!vehicleSnapshot.hasData || !categorySnapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final categories = categorySnapshot.data!;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _BudgetPanel(
                      repository: _repository,
                      vehicles: vehicles,
                      defaultCurrency: _preferences.currency,
                      busy: _busy,
                      onSave: (budget) =>
                          _change(() => _repository.saveBudget(budget)),
                    ),
                    const Divider(height: 34),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            context.recordText('Recurring expenses'),
                            style: text.titleLarge,
                          ),
                        ),
                        IconButton(
                          tooltip: context.recordText('Add template'),
                          icon: const Icon(Icons.add_circle_outline),
                          onPressed: _busy
                              ? null
                              : () => _editTemplate(vehicles, categories),
                        ),
                      ],
                    ),
                    Text(
                      context.recordText(
                        'Use templates to record scheduled costs and advance their next due date.',
                      ),
                      style: text.bodyMedium,
                    ),
                    StreamBuilder<List<RecurringExpense>>(
                      stream: _templateStream,
                      builder: (context, snapshot) {
                        if (snapshot.hasError) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Text(
                              context.recordText(
                                'Could not load recurring expenses.',
                              ),
                            ),
                          );
                        }
                        if (!snapshot.hasData) {
                          return const LinearProgressIndicator();
                        }
                        final entries = snapshot.data!;
                        if (entries.isEmpty) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            child: Text(
                              context.recordText('No recurring templates yet.'),
                            ),
                          );
                        }
                        return Column(
                          children: [
                            for (final entry in entries)
                              ListTile(
                                contentPadding: EdgeInsets.zero,
                                leading: const Icon(Icons.repeat),
                                title: Text(entry.title),
                                subtitle: Text(
                                  '${formatRecordMoney(context, entry.amountMinor, entry.currency)} · ${formatRecordDate(context, entry.nextDue)}',
                                ),
                                onTap: _busy
                                    ? null
                                    : () => _editTemplate(
                                        vehicles,
                                        categories,
                                        entry,
                                      ),
                                trailing: PopupMenuButton<String>(
                                  enabled: !_busy,
                                  itemBuilder: (context) => [
                                    PopupMenuItem(
                                      value: 'record',
                                      child: Text(
                                        context.recordText('Record expense'),
                                      ),
                                    ),
                                    PopupMenuItem(
                                      value: 'edit',
                                      child: Text(context.recordText('Edit')),
                                    ),
                                    PopupMenuItem(
                                      value: 'delete',
                                      child: Text(context.recordText('Delete')),
                                    ),
                                  ],
                                  onSelected: (action) {
                                    switch (action) {
                                      case 'record':
                                        _recordTemplate(entry);
                                      case 'edit':
                                        _editTemplate(
                                          vehicles,
                                          categories,
                                          entry,
                                        );
                                      case 'delete':
                                        _deleteTemplate(entry);
                                    }
                                  },
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                    const Divider(height: 34),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            context.recordText('Expense categories'),
                            style: text.titleLarge,
                          ),
                        ),
                        IconButton(
                          tooltip: context.recordText('Add category'),
                          icon: const Icon(Icons.add_circle_outline),
                          onPressed: _busy ? null : _editCategory,
                        ),
                      ],
                    ),
                    for (final category in categories)
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(context.recordText(category.name)),
                        leading: Icon(
                          category.displayIcon,
                          color: category.displayColor,
                        ),
                        trailing: category.builtIn
                            ? null
                            : IconButton(
                                tooltip: context.recordText('Delete'),
                                icon: const Icon(Icons.delete_outline),
                                onPressed: _busy
                                    ? null
                                    : () => _deleteCategory(category),
                              ),
                        onTap: category.builtIn || _busy
                            ? null
                            : () => _editCategory(category),
                      ),
                  ],
                );
              },
            );
          },
        ),
      ],
    );
  }
}

class _BudgetPanel extends StatefulWidget {
  const _BudgetPanel({
    required this.repository,
    required this.vehicles,
    required this.defaultCurrency,
    required this.busy,
    required this.onSave,
  });

  final GarageRepository repository;
  final List<Vehicle> vehicles;
  final String defaultCurrency;
  final bool busy;
  final ValueChanged<Budget> onSave;

  @override
  State<_BudgetPanel> createState() => _BudgetPanelState();
}

class _BudgetPanelState extends State<_BudgetPanel> {
  String _vehicle = '';
  late String _currency = widget.defaultCurrency;
  late Stream<Budget?> _budget = _watchBudget();
  late Stream<GarageSnapshot> _summary = _watchSummary();

  Stream<Budget?> _watchBudget() => widget.repository.watchBudget(
    _vehicle.isEmpty ? null : _vehicle,
    _currency,
  );

  Stream<GarageSnapshot> _watchSummary() {
    final now = DateTime.now();
    return widget.repository.watchSummary(
      EntryFilter(
        vehicleId: _vehicle.isEmpty ? null : _vehicle,
        currency: _currency,
        start: DateTime(now.year, now.month),
        end: DateTime(now.year, now.month + 1),
      ),
    );
  }

  void _change(VoidCallback update) {
    setState(() {
      update();
      _budget = _watchBudget();
      _summary = _watchSummary();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          context.recordText('Monthly budget'),
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 14),
        RecordChoice<String>(
          label: 'Vehicle',
          value: _vehicle,
          options: {
            '': 'All vehicles',
            for (final vehicle in widget.vehicles) vehicle.id: vehicle.name,
          },
          onChanged: (value) => _change(() => _vehicle = value ?? ''),
        ),
        RecordChoice<String>(
          label: 'Currency',
          value: _currency,
          options: {
            for (final currency in Preferences.currencies) currency: currency,
          },
          onChanged: (value) => _change(() => _currency = value!),
        ),
        StreamBuilder<Budget?>(
          key: ValueKey((_vehicle, _currency)),
          stream: _budget,
          builder: (context, budgetSnapshot) {
            if (budgetSnapshot.hasError) {
              return Text(context.recordText('Could not load the budget.'));
            }
            if (budgetSnapshot.connectionState == ConnectionState.waiting) {
              return const LinearProgressIndicator();
            }
            final value = budgetSnapshot.data?.amountMinor ?? 0;
            return StreamBuilder<GarageSnapshot>(
              stream: _summary,
              builder: (context, summarySnapshot) {
                final summary = summarySnapshot.data;
                final spending = summary == null
                    ? null
                    : summary.totals[_currency] ?? 0;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (value > 0 && spending != null) ...[
                      Text(
                        '${formatRecordMoney(context, spending, _currency)} / ${formatRecordMoney(context, value, _currency)}',
                      ),
                      const SizedBox(height: 8),
                      Semantics(
                        label: context.recordText('Monthly budget used'),
                        child: TweenAnimationBuilder<double>(
                          tween: Tween(
                            begin: 0,
                            end: (spending / value).clamp(0, 1),
                          ),
                          duration: MediaQuery.disableAnimationsOf(context)
                              ? Duration.zero
                              : const Duration(milliseconds: 250),
                          builder: (context, progress, _) =>
                              LinearProgressIndicator(
                                value: progress,
                                color: spending > value
                                    ? Theme.of(context).colorScheme.error
                                    : null,
                              ),
                        ),
                      ),
                      if (spending > value)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            context.recordText('Monthly budget exceeded.'),
                          ),
                        ),
                    ] else if (value > 0)
                      Text(formatRecordMoney(context, value, _currency))
                    else
                      Text(
                        context.recordText(
                          'Set a limit to track monthly spending.',
                        ),
                      ),
                    const SizedBox(height: 10),
                    OutlinedButton.icon(
                      onPressed: widget.busy
                          ? null
                          : () async {
                              final amount = await showDialog<int>(
                                context: context,
                                builder: (context) => _BudgetDialog(
                                  currency: _currency,
                                  amount: value,
                                ),
                              );
                              if (amount != null && mounted) {
                                widget.onSave(
                                  Budget(
                                    vehicleId: _vehicle.isEmpty
                                        ? null
                                        : _vehicle,
                                    currency: _currency,
                                    amountMinor: amount,
                                  ),
                                );
                              }
                            },
                      icon: const Icon(Icons.edit_outlined),
                      label: Text(context.recordText('Set budget')),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ],
    );
  }
}

class _BudgetDialog extends StatefulWidget {
  const _BudgetDialog({required this.currency, required this.amount});

  final String currency;
  final int amount;

  @override
  State<_BudgetDialog> createState() => _BudgetDialogState();
}

class _BudgetDialogState extends State<_BudgetDialog> {
  final _form = GlobalKey<FormState>();
  late final _amount = TextEditingController(
    text: widget.amount == 0
        ? ''
        : (widget.amount / moneyScale(widget.currency)).toString(),
  );

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    scrollable: true,
    title: Text(context.recordText('Monthly budget')),
    content: Form(
      key: _form,
      child: RecordInput(
        controller: _amount,
        label: 'Amount',
        required: true,
        number: true,
        maximum: 100000000000,
        suffix: widget.currency,
      ),
    ),
    actions: [
      if (widget.amount > 0)
        TextButton(
          onPressed: () => Navigator.pop(context, 0),
          child: Text(context.recordText('Remove budget')),
        ),
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: Text(context.recordText('Cancel')),
      ),
      FilledButton(
        onPressed: () {
          if (_form.currentState!.validate()) {
            Navigator.pop(
              context,
              (double.parse(_amount.text.trim()) * moneyScale(widget.currency))
                  .round(),
            );
          }
        },
        child: Text(context.recordText('Save')),
      ),
    ],
  );
}

class _CategoryDialog extends StatefulWidget {
  const _CategoryDialog({this.original});

  final ExpenseCategory? original;

  @override
  State<_CategoryDialog> createState() => _CategoryDialogState();
}

class _CategoryDialogState extends State<_CategoryDialog> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.original?.name);
  late int _icon = widget.original?.icon ?? 0;
  late int _color = widget.original?.color ?? 0;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    scrollable: true,
    title: Text(
      context.recordText(
        widget.original == null ? 'Add category' : 'Edit category',
      ),
    ),
    content: Form(
      key: _form,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RecordInput(controller: _name, label: 'Name', required: true),
          Text(context.recordText('Icon')),
          Wrap(
            spacing: 5,
            children: [
              for (final option in expenseCategoryIcons.entries)
                IconButton(
                  isSelected: option.key == _icon,
                  tooltip: context.recordText(_categoryIconLabels[option.key]!),
                  icon: Icon(option.value),
                  selectedIcon: Icon(
                    option.value,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  onPressed: () => setState(() => _icon = option.key),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(context.recordText('Colour')),
          Wrap(
            spacing: 5,
            children: [
              for (final option in expenseCategoryColors.entries)
                IconButton(
                  tooltip: context.recordText(_colorLabels[option.key]!),
                  icon: Icon(
                    option.key == _color ? Icons.check_circle : Icons.circle,
                    color: option.value,
                  ),
                  onPressed: () => setState(() => _color = option.key),
                ),
            ],
          ),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: Text(context.recordText('Cancel')),
      ),
      FilledButton(
        onPressed: () {
          if (!_form.currentState!.validate()) return;
          Navigator.pop(
            context,
            ExpenseCategory(
              id: widget.original?.id ?? const Uuid().v4(),
              name: _name.text.trim(),
              icon: _icon,
              color: _color,
            ),
          );
        },
        child: Text(context.recordText('Save')),
      ),
    ],
  );
}

class _RecurringDialog extends StatefulWidget {
  const _RecurringDialog({
    required this.vehicles,
    required this.categories,
    required this.currency,
    this.original,
  });

  final List<Vehicle> vehicles;
  final List<ExpenseCategory> categories;
  final String currency;
  final RecurringExpense? original;

  @override
  State<_RecurringDialog> createState() => _RecurringDialogState();
}

class _RecurringDialogState extends State<_RecurringDialog> {
  final _form = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.original?.title);
  late final _interval = TextEditingController(
    text: (widget.original?.intervalDays ?? 30).toString(),
  );
  late final _amount = TextEditingController(
    text: widget.original == null
        ? ''
        : (widget.original!.amountMinor / moneyScale(_currency)).toString(),
  );
  late String _vehicle = widget.original?.vehicleId ?? widget.vehicles.first.id;
  late String _category =
      widget.original?.categoryId ?? widget.categories.first.id;
  late String _currency = widget.original?.currency ?? widget.currency;
  late DateTime _due = widget.original?.nextDue ?? DateTime.now();

  @override
  void dispose() {
    _title.dispose();
    _interval.dispose();
    _amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    scrollable: true,
    title: Text(
      context.recordText(
        widget.original == null ? 'Add template' : 'Edit template',
      ),
    ),
    content: Form(
      key: _form,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          RecordInput(controller: _title, label: 'Description', required: true),
          RecordChoice<String>(
            label: 'Vehicle',
            value: _vehicle,
            options: {
              for (final vehicle in widget.vehicles) vehicle.id: vehicle.name,
            },
            onChanged: (value) => setState(() => _vehicle = value!),
            required: true,
          ),
          RecordChoice<String>(
            label: 'Category',
            value: _category,
            options: {for (final item in widget.categories) item.id: item.name},
            onChanged: (value) => setState(() => _category = value!),
            required: true,
          ),
          RecordChoice<String>(
            label: 'Currency',
            value: _currency,
            options: {
              for (final currency in {...Preferences.currencies, _currency})
                currency: currency,
            },
            onChanged: (value) => setState(() => _currency = value!),
          ),
          RecordInput(
            controller: _amount,
            label: 'Amount',
            required: true,
            number: true,
            minimum: 1 / moneyScale(_currency),
            maximum: 100000000000,
            suffix: _currency,
          ),
          RecordInput(
            controller: _interval,
            label: 'Repeat interval',
            required: true,
            integer: true,
            minimum: 1,
            maximum: 36500,
            suffix: context.recordText('days'),
          ),
          RecordDateField(
            label: 'Scheduled date',
            value: _due,
            onChanged: (value) => setState(() => _due = value!),
          ),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: Text(context.recordText('Cancel')),
      ),
      FilledButton(
        onPressed: () {
          if (!_form.currentState!.validate()) return;
          Navigator.pop(
            context,
            RecurringExpense(
              id: widget.original?.id ?? const Uuid().v4(),
              vehicleId: _vehicle,
              categoryId: _category,
              title: _title.text.trim(),
              currency: _currency,
              amountMinor:
                  (double.parse(_amount.text.trim()) * moneyScale(_currency))
                      .round(),
              intervalDays: int.parse(_interval.text.trim()),
              nextDue: _due,
            ),
          );
        },
        child: Text(context.recordText('Save')),
      ),
    ],
  );
}

const _categoryIconLabels = {
  0: 'Category',
  1: 'Fuel',
  2: 'Service',
  3: 'Parking',
  4: 'Travel',
  5: 'Payments',
  6: 'Insurance',
};
const _colorLabels = {
  0: 'System colour',
  1: 'Green',
  2: 'Blue',
  3: 'Orange',
  4: 'Purple',
  5: 'Teal',
};
