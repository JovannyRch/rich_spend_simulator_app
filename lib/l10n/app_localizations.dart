import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('es'),
  ];

  /// The title of the application
  ///
  /// In en, this message translates to:
  /// **'Rich Spend Simulator'**
  String get appTitle;

  /// Tooltip for person selector button
  ///
  /// In en, this message translates to:
  /// **'Select Person'**
  String get selectPerson;

  /// Button to change wealthy person
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// Label showing net worth
  ///
  /// In en, this message translates to:
  /// **'Net Worth: {amount}'**
  String netWorth(String amount);

  /// Label for remaining fortune display
  ///
  /// In en, this message translates to:
  /// **'Remaining Fortune'**
  String get remainingFortune;

  /// Button text to purchase an item
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get buy;

  /// Shows quantity of items owned
  ///
  /// In en, this message translates to:
  /// **'Owned: {count}'**
  String owned(int count);

  /// Title of person selector dialog
  ///
  /// In en, this message translates to:
  /// **'Select Wealthy Person'**
  String get selectWealthyPerson;

  /// Subtitle in person selector dialog
  ///
  /// In en, this message translates to:
  /// **'Choose whose fortune to spend'**
  String get chooseFortuneToSpend;

  /// Cancel button text
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Snackbar message when person is selected
  ///
  /// In en, this message translates to:
  /// **'Now spending {name}\'s fortune!'**
  String nowSpending(String name);

  /// Error message when cannot afford item
  ///
  /// In en, this message translates to:
  /// **'Insufficient funds!'**
  String get insufficientFunds;

  /// Success message when multiple items purchased
  ///
  /// In en, this message translates to:
  /// **'Bought {count} {itemName}!'**
  String boughtItems(int count, String itemName);

  /// Message when ad fails to load
  ///
  /// In en, this message translates to:
  /// **'Ad not available. Try again later.'**
  String get adNotAvailable;

  /// Success message after watching rewarded ad
  ///
  /// In en, this message translates to:
  /// **'\$1,000,000,000 earned! 🎉'**
  String get moneyEarned;

  /// Button label for watching rewarded ad
  ///
  /// In en, this message translates to:
  /// **'Watch Ad to Earn \$1B'**
  String get watchAdToEarn;

  /// Tooltip for buying 10 items
  ///
  /// In en, this message translates to:
  /// **'Buy 10'**
  String get buyMultiple10;

  /// Tooltip for buying 100 items
  ///
  /// In en, this message translates to:
  /// **'Buy 100'**
  String get buyMultiple100;

  /// Button to rate the app
  ///
  /// In en, this message translates to:
  /// **'Rate App'**
  String get rateApp;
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
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
