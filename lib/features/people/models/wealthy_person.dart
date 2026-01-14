class WealthyPerson {
  final String id;
  final String name;
  final String image;
  final double netWorth;
  final String currency;

  const WealthyPerson({
    required this.id,
    required this.name,
    required this.image,
    required this.netWorth,
    required this.currency,
  });

  WealthyPerson copyWith({
    String? id,
    String? name,
    String? image,
    double? netWorth,
    String? currency,
  }) {
    return WealthyPerson(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      netWorth: netWorth ?? this.netWorth,
      currency: currency ?? this.currency,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is WealthyPerson &&
        other.id == id &&
        other.name == name &&
        other.image == image &&
        other.netWorth == netWorth &&
        other.currency == currency;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        image.hashCode ^
        netWorth.hashCode ^
        currency.hashCode;
  }

  @override
  String toString() {
    return 'WealthyPerson(id: $id, name: $name, image: $image, netWorth: $netWorth, currency: $currency)';
  }
}
