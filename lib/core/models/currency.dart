class Currency {
  final String code;
  final String symbol;
  final String name;

  const Currency({
    required this.code,
    required this.symbol,
    required this.name,
  });

  static const usd = Currency(
    code: 'USD',
    symbol: '\$',
    name: 'US Dollar',
  );

  static const eur = Currency(
    code: 'EUR',
    symbol: '€',
    name: 'Euro',
  );

  static const gbp = Currency(
    code: 'GBP',
    symbol: '£',
    name: 'British Pound',
  );

  static const jpy = Currency(
    code: 'JPY',
    symbol: '¥',
    name: 'Japanese Yen',
  );

  static const List<Currency> availableCurrencies = [
    usd,
    eur,
    gbp,
    jpy,
  ];

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Currency && other.code == code;
  }

  @override
  int get hashCode => code.hashCode;

  @override
  String toString() => 'Currency($code, $symbol, $name)';
}
