import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/intl.dart';

import '../../../core/domain/garage_repository.dart';
import '../../../core/services/preferences.dart';

const expenseCategoryIcons = <int, IconData>{
  0: Icons.category_outlined,
  1: Icons.local_gas_station_outlined,
  2: Icons.build_outlined,
  3: Icons.local_parking_outlined,
  4: Icons.route_outlined,
  5: Icons.payments_outlined,
  6: Icons.verified_user_outlined,
};

const expenseCategoryColors = <int, Color?>{
  0: null,
  1: Colors.green,
  2: Colors.blue,
  3: Colors.deepOrange,
  4: Colors.purple,
  5: Colors.teal,
};

extension ExpenseCategoryPresentation on ExpenseCategory {
  IconData get displayIcon => builtIn
      ? switch (id) {
          'fuel' => Icons.local_gas_station_outlined,
          'charging' => Icons.ev_station_outlined,
          'service' || 'repairs' => Icons.build_outlined,
          'parking' => Icons.local_parking_outlined,
          'insurance' => Icons.verified_user_outlined,
          'toll' => Icons.route_outlined,
          'washing' => Icons.water_drop_outlined,
          'tyres' => Icons.tire_repair_outlined,
          'battery' => Icons.battery_charging_full_outlined,
          _ => Icons.receipt_long_outlined,
        }
      : expenseCategoryIcons[icon] ?? Icons.category_outlined;

  Color? get displayColor => expenseCategoryColors[color];
}

extension EntryPresentation on EntryKind {
  IconData get icon => switch (this) {
    EntryKind.fuel => Icons.local_gas_station_outlined,
    EntryKind.charging => Icons.ev_station_outlined,
    EntryKind.expense => Icons.receipt_long_outlined,
    EntryKind.service => Icons.build_circle_outlined,
    EntryKind.odometer => Icons.speed_outlined,
    EntryKind.reminder => Icons.notifications_outlined,
    EntryKind.document => Icons.folder_copy_outlined,
    EntryKind.warranty => Icons.verified_user_outlined,
  };

  String get plural => switch (this) {
    EntryKind.fuel => 'Fuel history',
    EntryKind.charging => 'Charging history',
    EntryKind.expense => 'Expenses',
    EntryKind.service => 'Maintenance',
    EntryKind.odometer => 'Odometer history',
    EntryKind.reminder => 'Reminders',
    EntryKind.document => 'Documents',
    EntryKind.warranty => 'Warranties',
  };

  String get addLabel => switch (this) {
    EntryKind.fuel => 'Add fuel',
    EntryKind.charging => 'Add charge',
    EntryKind.expense => 'Add expense',
    EntryKind.service => 'Add service',
    EntryKind.odometer => 'Add odometer reading',
    EntryKind.reminder => 'Add reminder',
    EntryKind.document => 'Add document',
    EntryKind.warranty => 'Add warranty',
  };
}

String recordRoute({EntryKind? type, String? vehicleId, bool add = false}) {
  return Uri(
    path: add ? '/records/new' : '/records',
    queryParameters: {
      if (type != null) 'type': type.name,
      'vehicle': ?vehicleId,
    },
  ).toString();
}

void showRecordMessage(BuildContext context, String message) {
  final saved = message == 'Saved';
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Row(
          children: [
            if (saved)
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.6, end: 1),
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : const Duration(milliseconds: 280),
                curve: Curves.easeOutBack,
                builder: (context, scale, child) =>
                    Transform.scale(scale: scale, child: child),
                child: const Icon(Icons.check_circle_outline),
              )
            else
              const Icon(Icons.info_outline),
            const SizedBox(width: 12),
            Expanded(child: Text(context.recordText(message))),
          ],
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
}

Future<bool> confirmRecordAction(
  BuildContext context, {
  required String title,
  required String message,
  required String action,
}) async {
  return await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(context.recordText(title)),
          content: Text(context.recordText(message)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(context.recordText('Cancel')),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(context.recordText(action)),
            ),
          ],
        ),
      ) ??
      false;
}

String formatRecordDate(BuildContext context, DateTime date) {
  final preferences = GetIt.I.isRegistered<Preferences>()
      ? GetIt.I<Preferences>()
      : null;
  return DateFormat(
    preferences?.datePattern,
    Localizations.localeOf(context).toLanguageTag(),
  ).format(date.toLocal());
}

String formatRecordMoney(BuildContext context, int minor, String currency) {
  final format = NumberFormat.simpleCurrency(
    name: currency,
    locale: Localizations.localeOf(context).toLanguageTag(),
  );
  return format.format(minor / moneyScale(currency));
}

int moneyScale(String currency) {
  final decimals = NumberFormat.simpleCurrency(name: currency).decimalDigits;
  return switch (decimals) {
    0 => 1,
    3 => 1000,
    4 => 10000,
    _ => 100,
  };
}

class RecordEmpty extends StatelessWidget {
  const RecordEmpty({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    this.action,
  });

  final IconData icon;
  final String title;
  final String description;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final reduce = MediaQuery.disableAnimationsOf(context);
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 380),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.8, end: 1),
                duration: reduce
                    ? Duration.zero
                    : const Duration(milliseconds: 340),
                curve: Curves.easeOutBack,
                builder: (context, scale, child) =>
                    Transform.scale(scale: scale, child: child),
                child: CircleAvatar(
                  radius: 32,
                  backgroundColor: theme.colorScheme.primaryContainer,
                  foregroundColor: theme.colorScheme.onPrimaryContainer,
                  child: Icon(icon, size: 28),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                context.recordText(title),
                style: theme.textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                context.recordText(description),
                textAlign: TextAlign.center,
              ),
              if (action != null) ...[const SizedBox(height: 20), action!],
            ],
          ),
        ),
      ),
    );
  }
}

class RecordFormLayout extends StatelessWidget {
  const RecordFormLayout({
    super.key,
    required this.title,
    required this.children,
    this.onSave,
    this.saving = false,
  });

  final String title;
  final List<Widget> children;
  final VoidCallback? onSave;
  final bool saving;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.recordText(title))),
      bottomNavigationBar: onSave == null
          ? null
          : Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.viewInsetsOf(context).bottom,
              ),
              child: SafeArea(
                top: false,
                child: Center(
                  heightFactor: 1,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 680),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 6, 20, 12),
                      child: SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: saving ? null : onSave,
                          icon: saving
                              ? const SizedBox.square(
                                  dimension: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.check),
                          label: Text(context.recordText('Save')),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: ListView(
              padding: EdgeInsets.fromLTRB(20, 8, 20, onSave == null ? 32 : 10),
              children: children,
            ),
          ),
        ),
      ),
    );
  }
}

class RecordInput extends StatelessWidget {
  const RecordInput({
    super.key,
    required this.controller,
    required this.label,
    this.required = false,
    this.integer = false,
    this.number = false,
    this.minimum = 0,
    this.maximum,
    this.lines = 1,
    this.onChanged,
    this.validator,
    this.suffix,
  });

  final TextEditingController controller;
  final String label;
  final bool required;
  final bool integer;
  final bool number;
  final num minimum;
  final num? maximum;
  final int lines;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final String? suffix;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        maxLines: lines,
        keyboardType: number || integer
            ? TextInputType.numberWithOptions(decimal: !integer)
            : lines > 1
            ? TextInputType.multiline
            : TextInputType.text,
        decoration: InputDecoration(
          labelText: context.recordText(label),
          suffixText: suffix,
        ),
        onChanged: onChanged,
        validator: (input) {
          final value = input?.trim() ?? '';
          if (value.isEmpty) {
            return required ? context.recordText('Required') : null;
          }
          if (number || integer) {
            final parsed = integer
                ? int.tryParse(value)
                : double.tryParse(value);
            if (parsed == null ||
                !parsed.isFinite ||
                parsed < minimum ||
                (maximum != null && parsed > maximum!)) {
              return context.recordText('Enter a valid number');
            }
          }
          return validator?.call(input);
        },
      ),
    );
  }
}

class RecordChoice<T> extends StatelessWidget {
  const RecordChoice({
    super.key,
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
    this.required = false,
  });

  final String label;
  final T? value;
  final Map<T, String> options;
  final ValueChanged<T?> onChanged;
  final bool required;

  @override
  Widget build(BuildContext context) {
    final initial = options.containsKey(value) ? value : null;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: DropdownButtonFormField<T>(
        key: ValueKey((label, initial)),
        initialValue: initial,
        isExpanded: true,
        decoration: InputDecoration(labelText: context.recordText(label)),
        items: [
          for (final option in options.entries)
            DropdownMenuItem<T>(
              value: option.key,
              child: Text(
                context.recordText(option.value),
                overflow: TextOverflow.ellipsis,
              ),
            ),
        ],
        onChanged: onChanged,
        validator: (selected) => required && selected == null
            ? context.recordText('Required')
            : null,
      ),
    );
  }
}

class RecordDateField extends StatelessWidget {
  const RecordDateField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.clearable = false,
    this.includeTime = false,
    this.required = false,
  });

  final String label;
  final DateTime? value;
  final ValueChanged<DateTime?> onChanged;
  final bool clearable;
  final bool includeTime;
  final bool required;

  @override
  Widget build(BuildContext context) {
    return FormField<DateTime>(
      key: ValueKey((label, value)),
      initialValue: value,
      validator: (date) =>
          required && date == null ? context.recordText('Required') : null,
      builder: (state) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () async {
            final initialDate = value?.toLocal() ?? DateTime.now();
            final date = await showDatePicker(
              context: context,
              initialDate: initialDate,
              firstDate: DateTime(
                initialDate.year < 1900 ? initialDate.year : 1900,
              ),
              lastDate: DateTime(
                initialDate.year > 2200 ? initialDate.year : 2200,
                12,
                31,
              ),
            );
            if (date == null || !context.mounted) return;
            final time = includeTime
                ? await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.fromDateTime(
                      value?.toLocal() ?? DateTime.now(),
                    ),
                  )
                : const TimeOfDay(hour: 12, minute: 0);
            if (time == null || !context.mounted) return;
            onChanged(
              DateTime(date.year, date.month, date.day, time.hour, time.minute),
            );
          },
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: context.recordText(label),
              errorText: state.errorText,
              prefixIcon: const Icon(Icons.calendar_today_outlined),
              suffixIcon: clearable && value != null
                  ? IconButton(
                      tooltip: context.recordText('Clear'),
                      onPressed: () => onChanged(null),
                      icon: const Icon(Icons.clear),
                    )
                  : null,
            ),
            child: Text(
              value == null
                  ? context.recordText('Select date')
                  : includeTime
                  ? '${formatRecordDate(context, value!)} · ${TimeOfDay.fromDateTime(value!.toLocal()).format(context)}'
                  : formatRecordDate(context, value!),
            ),
          ),
        ),
      ),
    );
  }
}

extension RecordLocalization on BuildContext {
  String recordText(String text) =>
      Localizations.localeOf(this).languageCode == 'ml'
      ? _malayalam[text] ?? text
      : text;
}

const _malayalam = <String, String>{
  'Vehicles': 'വാഹനങ്ങൾ',
  'Vehicle insights': 'വാഹന സ്ഥിതിവിവരക്കണക്കുകൾ',
  'Vehicle unavailable': 'വാഹനം ലഭ്യമല്ല',
  'The vehicle could not be opened.': 'വാഹനത്തിന്റെ വിവരങ്ങൾ തുറക്കാനായില്ല.',
  'Choose vehicle photo': 'വാഹനത്തിന്റെ ചിത്രം തിരഞ്ഞെടുക്കുക',
  'Remove photo': 'ചിത്രം നീക്കം ചെയ്യുക',
  'Active vehicle': 'സജീവ വാഹനം',
  'Set as active vehicle': 'സജീവ വാഹനമാക്കുക',
  'No archived vehicles': 'ആർക്കൈവ് ചെയ്ത വാഹനങ്ങളില്ല',
  'Car': 'കാർ',
  'Motorcycle': 'മോട്ടോർസൈക്കിൾ',
  'Scooter': 'സ്കൂട്ടർ',
  'Electric car': 'ഇലക്ട്രിക് കാർ',
  'Electric motorcycle or scooter':
      'ഇലക്ട്രിക് മോട്ടോർസൈക്കിൾ അല്ലെങ്കിൽ സ്കൂട്ടർ',
  'Other': 'മറ്റുള്ളവ',
  'Fuel': 'ഇന്ധനം',
  'Petrol': 'പെട്രോൾ',
  'Diesel': 'ഡീസൽ',
  'Electric': 'ഇലക്ട്രിക്',
  'Hybrid': 'ഹൈബ്രിഡ്',
  'Charging': 'ചാർജിങ്',
  'Expense': 'ചെലവ്',
  'Service': 'സർവീസ്',
  'Reminder': 'ഓർമ്മപ്പെടുത്തൽ',
  'Document': 'രേഖ',
  'Warranty': 'വാറന്റി',
  'Add record': 'രേഖ ചേർക്കുക',
  'Edit record': 'രേഖ തിരുത്തുക',
  'View record': 'രേഖ കാണുക',
  'Record': 'രേഖ',
  'Record unavailable': 'രേഖ ലഭ്യമല്ല',
  'The record could not be opened.': 'രേഖ തുറക്കാനായില്ല.',
  'No matching records': 'പൊരുത്തപ്പെടുന്ന രേഖകളില്ല',
  'Try a different filter or add a record.':
      'മറ്റൊരു ഫിൽട്ടർ ഉപയോഗിക്കുക അല്ലെങ്കിൽ ഒരു രേഖ ചേർക്കുക.',
  'Owner-wide': 'ഉടമയുമായി ബന്ധപ്പെട്ടത്',
  'Description': 'വിവരണം',
  'Price per unit': 'യൂണിറ്റിന് വില',
  'Total amount': 'ആകെ തുക',
  'Total spent': 'ആകെ ചെലവ്',
  'Fuel station': 'ഇന്ധന സ്റ്റേഷൻ',
  'Fuel refill': 'ഇന്ധനം നിറച്ചത്',
  'Full tank': 'ടാങ്ക് നിറയെ',
  'Partial refill': 'ഭാഗികമായി നിറച്ചത്',
  'Missed a refill': 'ഇന്ധനം നിറച്ചത് രേഖപ്പെടുത്താൻ വിട്ടുപോയി',
  'Missed a charge': 'ചാർജിങ് രേഖപ്പെടുത്താൻ വിട്ടുപോയി',
  'EV charging': 'ഇലക്ട്രിക് വാഹന ചാർജിങ്',
  'Energy consumed': 'ഉപയോഗിച്ച ഊർജം',
  'Charging location': 'ചാർജ് ചെയ്ത സ്ഥലം',
  'Charging type': 'ചാർജിങ് തരം',
  'Battery before charging': 'ചാർജ് ചെയ്യുന്നതിനു മുമ്പുള്ള ബാറ്ററി നില',
  'Battery after charging': 'ചാർജ് ചെയ്തതിനു ശേഷമുള്ള ബാറ്ററി നില',
  'Charging duration': 'ചാർജിങ് സമയം',
  'Payment method': 'പണമടച്ച രീതി',
  'Cash': 'പണം',
  'Card': 'കാർഡ്',
  'Bank transfer': 'ബാങ്ക് ട്രാൻസ്ഫർ',
  'Vendor': 'വിൽപ്പനക്കാരൻ',
  'Service category': 'സർവീസ് വിഭാഗം',
  'Service centre': 'സർവീസ് കേന്ദ്രം',
  'Total service cost': 'ആകെ സർവീസ് ചെലവ്',
  'Labour cost': 'തൊഴിൽ കൂലി',
  'Parts cost': 'ഭാഗങ്ങളുടെ വില',
  'Replaced parts': 'മാറ്റിയ ഭാഗങ്ങൾ',
  'Next service date': 'അടുത്ത സർവീസ് തീയതി',
  'Next service odometer': 'അടുത്ത സർവീസിനുള്ള ഓഡോമീറ്റർ റീഡിങ്',
  'Odometer reset or replacement': 'ഓഡോമീറ്റർ പുനഃക്രമീകരിച്ചോ മാറ്റിയോ',
  'Reminder type': 'ഓർമ്മപ്പെടുത്തലിന്റെ തരം',
  'Reminder calendar': 'ഓർമ്മപ്പെടുത്തലുകളുടെ കലണ്ടർ',
  'Priority': 'മുൻഗണന',
  'Due odometer': 'നിശ്ചയിച്ച ഓഡോമീറ്റർ റീഡിങ്',
  'Create reminder': 'ഓർമ്മപ്പെടുത്തൽ സൃഷ്ടിക്കുക',
  'Repeat interval': 'ആവർത്തന ഇടവേള',
  'Notify before the due date': 'അവസാന തീയതിക്കു മുമ്പ് അറിയിക്കുക',
  'Notification offsets': 'അറിയിപ്പ് മുൻകൂട്ടി നൽകേണ്ട ദിവസങ്ങൾ',
  'days': 'ദിവസം',
  'months': 'മാസം',
  'Tomorrow': 'നാളെ',
  'Snooze': 'തൽക്കാലം മാറ്റിവയ്ക്കുക',
  'Snoozed until': 'മാറ്റിവച്ച തീയതി',
  'Mark complete': 'പൂർത്തിയായതായി അടയാളപ്പെടുത്തുക',
  'Document type': 'രേഖയുടെ തരം',
  'Document number': 'രേഖാ നമ്പർ',
  'Issue date': 'നൽകിയ തീയതി',
  'File type': 'ഫയൽ തരം',
  'Product or part': 'ഉൽപ്പന്നം അല്ലെങ്കിൽ ഭാഗം',
  'Warranty type': 'വാറന്റി തരം',
  'Warranty duration': 'വാറന്റി കാലാവധി',
  'Serial number': 'സീരിയൽ നമ്പർ',
  'Vendor details': 'വിൽപ്പനക്കാരന്റെ വിവരങ്ങൾ',
  'Related service': 'ബന്ധപ്പെട്ട സർവീസ്',
  'Related document': 'ബന്ധപ്പെട്ട രേഖ',
  'Source record': 'ഉറവിട രേഖ',
  'Document file': 'രേഖാ ഫയൽ',
  'Purchase receipt': 'വാങ്ങിയതിന്റെ രസീത്',
  'Receipt or invoice': 'രസീത് അല്ലെങ്കിൽ ഇൻവോയ്സ്',
  'Warranty certificate': 'വാറന്റി സർട്ടിഫിക്കറ്റ്',
  'Tap to attach a file': 'ഫയൽ ചേർക്കാൻ ടാപ്പ് ചെയ്യുക',
  'File attached': 'ഫയൽ ചേർത്തു',
  'Remove attachment': 'അറ്റാച്ച്മെന്റ് നീക്കം ചെയ്യുക',
  'Yes': 'അതെ',
  'Date range': 'തീയതി പരിധി',
  'Period': 'കാലയളവ്',
  'All dates': 'എല്ലാ തീയതികളും',
  'Today': 'ഇന്ന്',
  'This week': 'ഈ ആഴ്ച',
  'This month': 'ഈ മാസം',
  'This year': 'ഈ വർഷം',
  'All categories': 'എല്ലാ വിഭാഗങ്ങളും',
  'All statuses': 'എല്ലാ നിലകളും',
  'Upcoming': 'വരാനിരിക്കുന്നത്',
  'Overdue': 'തീയതി കഴിഞ്ഞത്',
  'Completed': 'പൂർത്തിയായത്',
  'Active': 'സജീവം',
  'Expiring': 'കാലാവധി തീരാറായത്',
  'Expired': 'കാലാവധി കഴിഞ്ഞത്',
  'Expense settings': 'ചെലവ് ക്രമീകരണങ്ങൾ',
  'Expense categories': 'ചെലവ് വിഭാഗങ്ങൾ',
  'Add category': 'വിഭാഗം ചേർക്കുക',
  'Edit category': 'വിഭാഗം തിരുത്തുക',
  'Monthly budget': 'മാസ ബജറ്റ്',
  'Monthly budget used': 'ഉപയോഗിച്ച മാസ ബജറ്റ്',
  'Monthly budget exceeded.': 'മാസ ബജറ്റ് പരിധി കവിഞ്ഞു.',
  'Set budget': 'ബജറ്റ് നിശ്ചയിക്കുക',
  'Remove budget': 'ബജറ്റ് നീക്കം ചെയ്യുക',
  'Recurring expenses': 'ആവർത്തിക്കുന്ന ചെലവുകൾ',
  'Record expense': 'ചെലവ് രേഖപ്പെടുത്തുക',
  'Add template': 'മാതൃക ചേർക്കുക',
  'Edit template': 'മാതൃക തിരുത്തുക',
  'Scheduled date': 'നിശ്ചയിച്ച തീയതി',
  'Name': 'പേര്',
  'Retry': 'വീണ്ടും ശ്രമിക്കുക',
  'Loading': 'ലോഡ് ചെയ്യുന്നു',
  'Load more': 'കൂടുതൽ കാണുക',
  'Garage': 'ഗാരേജ്',
  'My garage': 'എന്റെ ഗാരേജ്',
  'Garage is empty': 'ഗാരേജ് കാലിയാണ്',
  'Add a vehicle to start tracking trips, costs and service.':
      'യാത്രകളും ചെലവുകളും സർവീസും രേഖപ്പെടുത്താൻ ഒരു വാഹനം ചേർക്കുക.',
  'Activity history': 'പ്രവർത്തന ചരിത്രം',
  'Vehicle history': 'വാഹന ചരിത്രം',
  'Add vehicle': 'വാഹനം ചേർക്കുക',
  'Edit vehicle': 'വാഹനം തിരുത്തുക',
  'Add fuel': 'ഇന്ധനം ചേർക്കുക',
  'Add charge': 'ചാർജിങ് ചേർക്കുക',
  'Add expense': 'ചെലവ് ചേർക്കുക',
  'Add service': 'സർവീസ് ചേർക്കുക',
  'Add odometer reading': 'ഓഡോമീറ്റർ റീഡിങ് ചേർക്കുക',
  'Add reminder': 'ഓർമ്മപ്പെടുത്തൽ ചേർക്കുക',
  'Add document': 'രേഖ ചേർക്കുക',
  'Add warranty': 'വാറന്റി ചേർക്കുക',
  'Fuel history': 'ഇന്ധന ചരിത്രം',
  'Charging history': 'ചാർജിങ് ചരിത്രം',
  'Expenses': 'ചെലവുകൾ',
  'Maintenance': 'പരിപാലനം',
  'Odometer history': 'ഓഡോമീറ്റർ ചരിത്രം',
  'Reminders': 'ഓർമ്മപ്പെടുത്തലുകൾ',
  'Documents': 'രേഖകൾ',
  'Warranties': 'വാറന്റികൾ',
  'All vehicles': 'എല്ലാ വാഹനങ്ങളും',
  'All activities': 'എല്ലാ പ്രവർത്തനങ്ങളും',
  'Vehicle': 'വാഹനം',
  'Vehicle type': 'വാഹന തരം',
  'Vehicle nickname': 'വാഹനത്തിന്റെ വിളിപ്പേര്',
  'Registration number': 'രജിസ്ട്രേഷൻ നമ്പർ',
  'Manufacturer': 'നിർമാതാവ്',
  'Model': 'മോഡൽ',
  'Variant': 'വേരിയന്റ്',
  'Manufacturing year': 'നിർമാണ വർഷം',
  'Fuel type': 'ഇന്ധന തരം',
  'Transmission': 'ട്രാൻസ്മിഷൻ',
  'Purchase date': 'വാങ്ങിയ തീയതി',
  'Purchase price': 'വാങ്ങിയ വില',
  'Initial odometer': 'ആദ്യ ഓഡോമീറ്റർ റീഡിങ്',
  'Current odometer': 'നിലവിലെ ഓഡോമീറ്റർ റീഡിങ്',
  'Odometer': 'ഓഡോമീറ്റർ',
  'Tank capacity': 'ടാങ്ക് ശേഷി',
  'Battery capacity': 'ബാറ്ററി ശേഷി',
  'Colour': 'നിറം',
  'Title': 'ശീർഷകം',
  'Category': 'വിഭാഗം',
  'Amount': 'തുക',
  'Currency': 'കറൻസി',
  'Quantity': 'അളവ്',
  'Date': 'തീയതി',
  'Date and time': 'തീയതിയും സമയവും',
  'Select date': 'തീയതി തിരഞ്ഞെടുക്കുക',
  'Due date': 'അവസാന തീയതി',
  'Expiry date': 'കാലാവധി തീരുന്ന തീയതി',
  'Notes': 'കുറിപ്പുകൾ',
  'Search records': 'രേഖകൾ തിരയുക',
  'Start date': 'ആരംഭ തീയതി',
  'End date': 'അവസാന തീയതി',
  'Save': 'സൂക്ഷിക്കുക',
  'Edit': 'തിരുത്തുക',
  'Delete': 'ഇല്ലാതാക്കുക',
  'Clear': 'മായ്ക്കുക',
  'Cancel': 'റദ്ദാക്കുക',
  'Required': 'നിർബന്ധമാണ്',
  'Enter a valid number': 'സാധുവായ സംഖ്യ നൽകുക',
  'Saved': 'സൂക്ഷിച്ചു',
  'Archived': 'ആർക്കൈവിൽ',
  'Archive': 'ആർക്കൈവ് ചെയ്യുക',
  'Restore': 'പുനഃസ്ഥാപിക്കുക',
  'Camera': 'ക്യാമറ',
  'Photo gallery': 'ചിത്രശേഖരം',
  'Import image or PDF': 'ചിത്രമോ PDF-ഓ ഇറക്കുമതി ചെയ്യുക',
  'Share': 'പങ്കിടുക',
  'Open': 'തുറക്കുക',
};
