// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Gasta como millonario';

  @override
  String get selectPerson => 'Seleccionar Persona';

  @override
  String get change => 'Cambiar';

  @override
  String netWorth(String amount) {
    return 'Patrimonio: $amount';
  }

  @override
  String get remainingFortune => 'Fortuna Restante';

  @override
  String get buy => 'Comprar';

  @override
  String owned(int count) {
    return 'Posees: $count';
  }

  @override
  String get selectWealthyPerson => 'Seleccionar Persona Adinerada';

  @override
  String get chooseFortuneToSpend => 'Elige la fortuna que quieres gastar';

  @override
  String get cancel => 'Cancelar';

  @override
  String nowSpending(String name) {
    return '¡Ahora gastando la fortuna de $name!';
  }

  @override
  String get insufficientFunds => '¡Fondos insuficientes!';

  @override
  String boughtItems(int count, String itemName) {
    return '¡Compraste $count $itemName!';
  }

  @override
  String get adNotAvailable => 'Anuncio no disponible. Inténtalo más tarde.';

  @override
  String get moneyEarned => '¡\$1,000,000,000 ganados! 🎉';

  @override
  String get watchAdToEarn => 'Ver Anuncio para Ganar \$1B';

  @override
  String get buyMultiple10 => 'Comprar 10';

  @override
  String get buyMultiple100 => 'Comprar 100';

  @override
  String get rateApp => 'Calificar App';
}
