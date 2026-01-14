import '../models/wealthy_person.dart';
import 'wealthy_person_repository.dart';
import 'wealthy_people_data.dart';

/// Local implementation of WealthyPersonRepository using static data
/// Future: Replace with RemoteWealthyPersonRepository for API calls
class LocalWealthyPersonRepository implements WealthyPersonRepository {
  @override
  Future<List<WealthyPerson>> getAll() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 100));
    return wealthyPeopleData;
  }

  @override
  Future<WealthyPerson?> getById(String id) async {
    await Future.delayed(const Duration(milliseconds: 50));
    try {
      return wealthyPeopleData.firstWhere((person) => person.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<WealthyPerson>> searchByName(String query) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final lowerQuery = query.toLowerCase();
    return wealthyPeopleData
        .where((person) => person.name.toLowerCase().contains(lowerQuery))
        .toList();
  }

  @override
  Future<WealthyPerson> getFeatured() async {
    await Future.delayed(const Duration(milliseconds: 50));
    return wealthyPeopleData.first;
  }
}
