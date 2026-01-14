import '../models/currency.dart';
import 'package:intl/intl.dart';

/// Service for managing currency display
/// Future: Can be extended to include real conversion logic
class CurrencyService {
  Currency _currentCurrency;

  CurrencyService({Currency? initialCurrency})
      : _currentCurrency = initialCurrency ?? Currency.usd;

  Currency get currentCurrency => _currentCurrency;

  void setCurrency(Currency currency) {
    _currentCurrency = currency;
  }

  /// Format amount with current currency symbol
  String formatAmount(double amount) {
    final symbol = _currentCurrency.symbol;
    
    if (amount >= 1000000000) {
      return '$symbol${(amount / 1000000000).toStringAsFixed(2)}B';
    } else if (amount >= 1000000) {
      return '$symbol${(amount / 1000000).toStringAsFixed(2)}M';
    } else if (amount >= 1000) {
      return '$symbol${(amount / 1000).toStringAsFixed(2)}K';
    } else {
      return '$symbol${amount.toStringAsFixed(2)}';
    }
  }

  /// Format amount with full number and comma separators
  String formatAmountFull(double amount) {
    final symbol = _currentCurrency.symbol;
    final formatter = NumberFormat('#,##0.00', 'en_US');
    return '$symbol${formatter.format(amount)}';
  }

  /// Convert amount between currencies
  /// For now, returns the same amount (no real conversion)
  /// Future: Implement real conversion logic with exchange rates
  double convertAmount(double amount, Currency from, Currency to) {
    // TODO: Implement real currency conversion
    // This would involve fetching exchange rates from an API
    return amount;
  }

  /// Get display amount in current currency
  /// For now, just returns the same amount
  /// Future: Convert from base currency to current currency
  double getDisplayAmount(double amount, {Currency? fromCurrency}) {
    if (fromCurrency == null || fromCurrency == _currentCurrency) {
      return amount;
    }
    return convertAmount(amount, fromCurrency, _currentCurrency);
  }
}
