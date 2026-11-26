import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ml.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ml'),
  ];

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @garage.
  ///
  /// In en, this message translates to:
  /// **'Garage'**
  String get garage;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @insights.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get insights;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @quickAdd.
  ///
  /// In en, this message translates to:
  /// **'Quick add'**
  String get quickAdd;

  /// No description provided for @addVehicle.
  ///
  /// In en, this message translates to:
  /// **'Add a vehicle'**
  String get addVehicle;

  /// No description provided for @addFuel.
  ///
  /// In en, this message translates to:
  /// **'Add fuel'**
  String get addFuel;

  /// No description provided for @addCharging.
  ///
  /// In en, this message translates to:
  /// **'Log a charge'**
  String get addCharging;

  /// No description provided for @addExpense.
  ///
  /// In en, this message translates to:
  /// **'Add expense'**
  String get addExpense;

  /// No description provided for @addService.
  ///
  /// In en, this message translates to:
  /// **'Add service'**
  String get addService;

  /// No description provided for @addReminder.
  ///
  /// In en, this message translates to:
  /// **'Add reminder'**
  String get addReminder;

  /// No description provided for @addOdometer.
  ///
  /// In en, this message translates to:
  /// **'Log odometer'**
  String get addOdometer;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'Every mile. Every detail.'**
  String get tagline;

  /// No description provided for @onboardGarage.
  ///
  /// In en, this message translates to:
  /// **'Your garage, reimagined'**
  String get onboardGarage;

  /// No description provided for @onboardGarageBody.
  ///
  /// In en, this message translates to:
  /// **'Keep every car, bike and scooter in one place. Your garage is always with you.'**
  String get onboardGarageBody;

  /// No description provided for @onboardMiles.
  ///
  /// In en, this message translates to:
  /// **'Know every mile'**
  String get onboardMiles;

  /// No description provided for @onboardMilesBody.
  ///
  /// In en, this message translates to:
  /// **'Log fill-ups and charging sessions, track running costs and see how your vehicles perform.'**
  String get onboardMilesBody;

  /// No description provided for @onboardService.
  ///
  /// In en, this message translates to:
  /// **'Never miss a service'**
  String get onboardService;

  /// No description provided for @onboardServiceBody.
  ///
  /// In en, this message translates to:
  /// **'Keep maintenance, documents and renewal dates together. Your records stay on this device.'**
  String get onboardServiceBody;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get start;

  /// No description provided for @startupError.
  ///
  /// In en, this message translates to:
  /// **'OdoLoom couldn’t open your garage.'**
  String get startupError;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @emptyGarage.
  ///
  /// In en, this message translates to:
  /// **'Your garage is empty'**
  String get emptyGarage;

  /// No description provided for @emptyGarageBody.
  ///
  /// In en, this message translates to:
  /// **'Add a vehicle to see its odometer, expenses, service history and upcoming reminders.'**
  String get emptyGarageBody;

  /// No description provided for @allVehicles.
  ///
  /// In en, this message translates to:
  /// **'All vehicles'**
  String get allVehicles;

  /// No description provided for @odometer.
  ///
  /// In en, this message translates to:
  /// **'Odometer'**
  String get odometer;

  /// No description provided for @thisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get thisMonth;

  /// No description provided for @lastMonth.
  ///
  /// In en, this message translates to:
  /// **'Last month'**
  String get lastMonth;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get thisWeek;

  /// No description provided for @thisYear.
  ///
  /// In en, this message translates to:
  /// **'This year'**
  String get thisYear;

  /// No description provided for @lastYear.
  ///
  /// In en, this message translates to:
  /// **'Last year'**
  String get lastYear;

  /// No description provided for @customRange.
  ///
  /// In en, this message translates to:
  /// **'Custom range'**
  String get customRange;

  /// No description provided for @reports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reports;

  /// No description provided for @totalExpenses.
  ///
  /// In en, this message translates to:
  /// **'Total expenses'**
  String get totalExpenses;

  /// No description provided for @distance.
  ///
  /// In en, this message translates to:
  /// **'Distance travelled'**
  String get distance;

  /// No description provided for @costPerDistance.
  ///
  /// In en, this message translates to:
  /// **'Cost per distance'**
  String get costPerDistance;

  /// No description provided for @fuelEfficiency.
  ///
  /// In en, this message translates to:
  /// **'Fuel efficiency'**
  String get fuelEfficiency;

  /// No description provided for @energyEfficiency.
  ///
  /// In en, this message translates to:
  /// **'Energy efficiency'**
  String get energyEfficiency;

  /// No description provided for @monthlySpending.
  ///
  /// In en, this message translates to:
  /// **'Monthly spending'**
  String get monthlySpending;

  /// No description provided for @upcomingReminders.
  ///
  /// In en, this message translates to:
  /// **'Upcoming reminders'**
  String get upcomingReminders;

  /// No description provided for @noReminders.
  ///
  /// In en, this message translates to:
  /// **'You’re all caught up.'**
  String get noReminders;

  /// No description provided for @recentActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent activity'**
  String get recentActivity;

  /// No description provided for @noActivity.
  ///
  /// In en, this message translates to:
  /// **'Vehicle records will appear here.'**
  String get noActivity;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @noData.
  ///
  /// In en, this message translates to:
  /// **'Add records to see this metric.'**
  String get noData;

  /// No description provided for @noExpenses.
  ///
  /// In en, this message translates to:
  /// **'No expenses in this period.'**
  String get noExpenses;

  /// No description provided for @loadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load your garage data.'**
  String get loadError;

  /// No description provided for @byCategory.
  ///
  /// In en, this message translates to:
  /// **'By category'**
  String get byCategory;

  /// No description provided for @byVehicle.
  ///
  /// In en, this message translates to:
  /// **'By vehicle'**
  String get byVehicle;

  /// No description provided for @serviceCount.
  ///
  /// In en, this message translates to:
  /// **'Service visits'**
  String get serviceCount;

  /// No description provided for @budgetUse.
  ///
  /// In en, this message translates to:
  /// **'Monthly budget'**
  String get budgetUse;

  /// No description provided for @nextService.
  ///
  /// In en, this message translates to:
  /// **'Next service'**
  String get nextService;

  /// No description provided for @noService.
  ///
  /// In en, this message translates to:
  /// **'Add a service record with a follow-up date or odometer.'**
  String get noService;

  /// No description provided for @fuelTrend.
  ///
  /// In en, this message translates to:
  /// **'Fuel efficiency trend'**
  String get fuelTrend;

  /// No description provided for @energyTrend.
  ///
  /// In en, this message translates to:
  /// **'Charging efficiency trend'**
  String get energyTrend;

  /// No description provided for @stats.
  ///
  /// In en, this message translates to:
  /// **'Vehicle statistics'**
  String get stats;

  /// No description provided for @ownershipCosts.
  ///
  /// In en, this message translates to:
  /// **'Ownership costs'**
  String get ownershipCosts;

  /// No description provided for @averageMonthly.
  ///
  /// In en, this message translates to:
  /// **'Average monthly expense'**
  String get averageMonthly;

  /// No description provided for @recentSpending.
  ///
  /// In en, this message translates to:
  /// **'Spending trend'**
  String get recentSpending;

  /// No description provided for @dateRange.
  ///
  /// In en, this message translates to:
  /// **'Date range'**
  String get dateRange;

  /// No description provided for @dismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismiss;

  /// No description provided for @byRecordType.
  ///
  /// In en, this message translates to:
  /// **'Spending by record type'**
  String get byRecordType;

  /// No description provided for @fuelAndEnergy.
  ///
  /// In en, this message translates to:
  /// **'Fuel and charging costs'**
  String get fuelAndEnergy;

  /// No description provided for @averageUnitPrice.
  ///
  /// In en, this message translates to:
  /// **'Average unit price'**
  String get averageUnitPrice;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ml'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ml':
      return AppLocalizationsMl();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
