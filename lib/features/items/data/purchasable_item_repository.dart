import '../models/purchasable_item.dart';

/// Abstract repository for purchasable items data
/// Future: Can be implemented with API calls, Firebase, etc.
abstract class PurchasableItemRepository {
  /// Get all purchasable items
  Future<List<PurchasableItem>> getAll();

  /// Get a purchasable item by ID
  Future<PurchasableItem?> getById(String id);

  /// Search items by name
  Future<List<PurchasableItem>> searchByName(String query);

  /// Get items filtered by price range
  Future<List<PurchasableItem>> getByPriceRange(double min, double max);

  /// Get featured/popular items
  Future<List<PurchasableItem>> getFeatured();
}
