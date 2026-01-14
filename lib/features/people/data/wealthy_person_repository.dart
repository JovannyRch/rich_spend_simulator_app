import '../models/wealthy_person.dart';

/// Abstract repository for wealthy people data
/// Future: Can be implemented with API calls, Firebase, etc.
abstract class WealthyPersonRepository {
  /// Get all wealthy people
  Future<List<WealthyPerson>> getAll();

  /// Get a wealthy person by ID
  Future<WealthyPerson?> getById(String id);

  /// Search wealthy people by name
  Future<List<WealthyPerson>> searchByName(String query);

  /// Get featured/default wealthy person
  Future<WealthyPerson> getFeatured();
}
