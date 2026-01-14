import '../../people/models/wealthy_person.dart';
import '../../items/models/purchasable_item.dart';

class SpendingManager {
  final WealthyPerson wealthyPerson;
  double remainingFortune;
  final Map<String, int> purchasedItems;

  SpendingManager({
    required this.wealthyPerson,
  })  : remainingFortune = wealthyPerson.netWorth,
        purchasedItems = {};

  /// Attempts to purchase an item
  /// Returns true if purchase was successful, false otherwise
  bool buyItem(PurchasableItem item) {
    if (canAfford(item)) {
      remainingFortune -= item.price;
      purchasedItems[item.id] = (purchasedItems[item.id] ?? 0) + 1;
      return true;
    }
    return false;
  }

  /// Checks if the user can afford an item
  bool canAfford(PurchasableItem item) {
    return remainingFortune >= item.price;
  }

  /// Gets the quantity purchased for a specific item
  int getQuantity(String itemId) {
    return purchasedItems[itemId] ?? 0;
  }

  /// Gets the total amount spent
  double getTotalSpent() {
    return wealthyPerson.netWorth - remainingFortune;
  }

  /// Gets the percentage of fortune spent
  double getSpentPercentage() {
    if (wealthyPerson.netWorth == 0) return 0;
    return (getTotalSpent() / wealthyPerson.netWorth) * 100;
  }

  /// Resets the spending state
  void reset() {
    remainingFortune = wealthyPerson.netWorth;
    purchasedItems.clear();
  }
}
