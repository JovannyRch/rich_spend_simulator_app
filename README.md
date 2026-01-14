# Rich Spend Simulator

A Flutter mobile application that allows users to simulate spending the fortune of the world's richest people.

## Features

- 🌍 **Multilingual Support** - English and Spanish localization
- 💰 **Currency Abstraction** - Display amounts in different currencies (ready for conversion logic)
- 🎨 **Smooth Animations** - Subtle, performant animations for better UX
- 📊 **Repository Pattern** - Clean architecture ready for backend integration
- 🔄 **Multiple Billionaires** - Choose whose fortune to spend
- 🛍️ **Diverse Items** - From coffee to NBA teams
- 📱 **Cross-platform** - Works on iOS, Android, Web, macOS, Windows, Linux

## Getting Started

### Prerequisites

- Flutter SDK (3.9.2 or higher)
- Dart SDK

### Installation

```bash
# Clone the repository
git clone https://github.com/yourusername/rich_spend_simulator.git

# Navigate to project directory
cd rich_spend_simulator

# Install dependencies
flutter pub get

# Generate localization files
flutter gen-l10n

# Run the app
flutter run
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── app.dart                  # App configuration
├── core/
│   ├── models/              # Shared models (Currency)
│   ├── services/            # Shared services (CurrencyService)
│   └── utils/               # Utility functions
├── features/
│   ├── people/              # Wealthy people feature
│   │   ├── models/          # WealthyPerson model
│   │   ├── data/            # Data layer & repository
│   │   └── ui/              # Person selector UI
│   ├── items/               # Purchasable items feature
│   │   ├── models/          # PurchasableItem model
│   │   └── data/            # Data layer & repository
│   └── simulator/           # Main simulator feature
│       ├── state/           # SpendingManager
│       └── ui/              # Simulator screen
└── l10n/                    # Localization files
    ├── app_en.arb          # English translations
    └── app_es.arb          # Spanish translations
```

## Architecture

### Repository Pattern
The app uses the Repository Pattern to abstract data sources, making it easy to switch from static data to a backend API:

- Abstract repository interfaces define the contract
- Local implementations use static data
- Ready to add remote implementations (see [BACKEND_INTEGRATION.md](BACKEND_INTEGRATION.md))

### State Management
- Currently uses simple `setState` for state management
- Architecture designed for easy migration to Riverpod or Bloc

### Localization
- Uses Flutter's official localization (flutter_localizations)
- ARB files for translations
- Easy to add new languages

## Localization

### Supported Languages
- 🇺🇸 English (en)
- 🇪🇸 Spanish (es)

### Adding a New Language

1. Create a new ARB file in `lib/l10n/`:
   ```bash
   lib/l10n/app_fr.arb  # For French
   ```

2. Copy translations from `app_en.arb` and translate

3. Add locale to `app.dart`:
   ```dart
   supportedLocales: const [
     Locale('en', ''),
     Locale('es', ''),
     Locale('fr', ''),  // Add new locale
   ],
   ```

4. Run code generation:
   ```bash
   flutter gen-l10n
   ```

## Currency Support

The app includes a `CurrencyService` that handles currency display:

- Multiple currency symbols (USD, EUR, GBP, JPY)
- Formatted display (B for billions, M for millions, K for thousands)
- Ready for real conversion logic (see `CurrencyService.convertAmount`)

## Backend Integration

The app is structured for easy backend integration. See [BACKEND_INTEGRATION.md](BACKEND_INTEGRATION.md) for a complete guide on:

- Creating remote repositories
- Adding API clients
- Implementing caching
- Migration strategy

## Performance Goals

- Small app size
- Minimal dependencies
- Smooth 60 FPS animations
- Fast startup time
- Efficient state updates

## Development Guidelines

- Keep widgets small and reusable
- Avoid business logic in UI widgets
- Use immutable models
- Prefer const widgets
- Write clean, readable code

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Roadmap

- [ ] Add real currency conversion
- [ ] Implement backend API
- [ ] Add user profiles and save progress
- [ ] Add social sharing
- [ ] Add more wealthy people and items
- [ ] Add achievements system
- [ ] Support more languages
- [ ] Add data visualization (charts)

