class PurchasableItem {
  final String id;
  final String name;
  final String image;
  final double price;
  final String currency;

  const PurchasableItem({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.currency,
  });

  PurchasableItem copyWith({
    String? id,
    String? name,
    String? image,
    double? price,
    String? currency,
  }) {
    return PurchasableItem(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      price: price ?? this.price,
      currency: currency ?? this.currency,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is PurchasableItem &&
        other.id == id &&
        other.name == name &&
        other.image == image &&
        other.price == price &&
        other.currency == currency;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        image.hashCode ^
        price.hashCode ^
        currency.hashCode;
  }

  @override
  String toString() {
    return 'PurchasableItem(id: $id, name: $name, image: $image, price: $price, currency: $currency)';
  }
}
