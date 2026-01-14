# Backend Integration Guide

This document outlines how to migrate from the current local data implementation to a remote backend.

## Current Architecture

The app uses a **Repository Pattern** with local implementations:

### Repositories
- `WealthyPersonRepository` - Abstract interface for wealthy people data
- `PurchasableItemRepository` - Abstract interface for purchasable items data

### Current Implementations
- `LocalWealthyPersonRepository` - Uses static data from `wealthy_people_data.dart`
- `LocalPurchasableItemRepository` - Uses static data from `purchasable_items_data.dart`

## Migration Steps

### 1. Create Remote Repositories

Create new implementations that fetch data from your backend:

```dart
// lib/features/people/data/remote_wealthy_person_repository.dart
class RemoteWealthyPersonRepository implements WealthyPersonRepository {
  final ApiClient _apiClient;

  RemoteWealthyPersonRepository(this._apiClient);

  @override
  Future<List<WealthyPerson>> getAll() async {
    final response = await _apiClient.get('/wealthy-people');
    return (response.data as List)
        .map((json) => WealthyPerson.fromJson(json))
        .toList();
  }

  // Implement other methods...
}
```

### 2. Add fromJson/toJson to Models

Update models to support JSON serialization:

```dart
class WealthyPerson {
  // ... existing code ...

  factory WealthyPerson.fromJson(Map<String, dynamic> json) {
    return WealthyPerson(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      netWorth: json['netWorth'].toDouble(),
      currency: json['currency'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'netWorth': netWorth,
      'currency': currency,
    };
  }
}
```

### 3. Dependency Injection

Use a service locator or dependency injection to switch implementations:

```dart
// In main.dart or app initialization
final apiClient = ApiClient(baseUrl: 'https://api.yourbackend.com');
final peopleRepo = RemoteWealthyPersonRepository(apiClient);
final itemsRepo = RemotePurchasableItemRepository(apiClient);

// Pass to screens via constructor or provider
```

### 4. Recommended Backend Structure

#### Firebase Option
- **Firestore Collections:**
  - `/wealthy-people/{id}`
  - `/purchasable-items/{id}`

#### REST API Option
- **Endpoints:**
  - `GET /api/v1/wealthy-people`
  - `GET /api/v1/wealthy-people/{id}`
  - `GET /api/v1/purchasable-items`
  - `GET /api/v1/purchasable-items/{id}`

### 5. Add Caching (Recommended)

Implement a caching layer to reduce API calls:

```dart
class CachedWealthyPersonRepository implements WealthyPersonRepository {
  final WealthyPersonRepository _remoteRepo;
  final CacheService _cache;

  // Use cache-first strategy...
}
```

## Testing

The repository pattern makes testing easy:

```dart
class MockWealthyPersonRepository implements WealthyPersonRepository {
  @override
  Future<List<WealthyPerson>> getAll() async {
    return [/* mock data */];
  }
}
```

## Migration Checklist

- [ ] Add JSON serialization to models
- [ ] Create API client service
- [ ] Implement remote repositories
- [ ] Add error handling and retry logic
- [ ] Implement caching strategy
- [ ] Update UI to handle loading states
- [ ] Add offline support (optional)
- [ ] Update tests
- [ ] Deploy backend API
- [ ] Switch to remote repositories in production
