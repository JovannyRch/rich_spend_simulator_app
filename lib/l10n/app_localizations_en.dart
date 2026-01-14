// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Rich Spend Simulator';

  @override
  String get selectPerson => 'Select Person';

  @override
  String get change => 'Change';

  @override
  String netWorth(String amount) {
    return 'Net Worth: $amount';
  }

  @override
  String get remainingFortune => 'Remaining Fortune';

  @override
  String get buy => 'Buy';

  @override
  String owned(int count) {
    return 'Owned: $count';
  }

  @override
  String get selectWealthyPerson => 'Select Wealthy Person';

  @override
  String get chooseFortuneToSpend => 'Choose whose fortune to spend';

  @override
  String get cancel => 'Cancel';

  @override
  String nowSpending(String name) {
    return 'Now spending $name\'s fortune!';
  }

  @override
  String get insufficientFunds => 'Insufficient funds!';

  @override
  String boughtItems(int count, String itemName) {
    return 'Bought $count $itemName!';
  }

  @override
  String get adNotAvailable => 'Ad not available. Try again later.';

  @override
  String get moneyEarned => '\$1,000,000,000 earned! 🎉';

  @override
  String get watchAdToEarn => 'Watch Ad to Earn \$1B';

  @override
  String get buyMultiple10 => 'Buy 10';

  @override
  String get buyMultiple100 => 'Buy 100';

  @override
  String get rateApp => 'Rate App';
}
