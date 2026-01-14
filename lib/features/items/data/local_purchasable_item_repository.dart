import '../models/purchasable_item.dart';
import 'purchasable_item_repository.dart';
import 'purchasable_items_data.dart';

/// Local implementation of PurchasableItemRepository using static data
/// Future: Replace with RemotePurchasableItemRepository for API calls
class LocalPurchasableItemRepository implements PurchasableItemRepository {
  @override
  Future<List<PurchasableItem>> getAll() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 100));
    return purchasableItemsData;
  }

  @override
  Future<PurchasableItem?> getById(String id) async {
    await Future.delayed(const Duration(milliseconds: 50));
    try {
      return purchasableItemsData.firstWhere((item) => item.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<PurchasableItem>> searchByName(String query) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final lowerQuery = query.toLowerCase();
    return purchasableItemsData
        .where((item) => item.name.toLowerCase().contains(lowerQuery))
        .toList();
  }

  @override
  Future<List<PurchasableItem>> getByPriceRange(double min, double max) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return purchasableItemsData
        .where((item) => item.price >= min && item.price <= max)
        .toList();
  }

  @override
  Future<List<PurchasableItem>> getFeatured() async {
    await Future.delayed(const Duration(milliseconds: 50));
    // Return first 5 items as "featured"
    return purchasableItemsData.take(5).toList();
  }
}
