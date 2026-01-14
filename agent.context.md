# Project Context — Billionaire Spending Simulator App

## 1. Project Overview
This project is a **mobile application built with Flutter** that allows users to simulate spending the fortune of the richest people in the world.

The main goal is to provide a **fast, lightweight, and visually engaging** experience where users can see how massive fortunes decrease as they "buy" extravagant items.

The app is inspired by popular "Spend X's Money" concepts, but aims for:
- Clean UI
- Smooth animations
- Configurable data
- Future backend extensibility

---

## 2. Core App Concept
- The user selects a **wealthy person** (e.g. billionaire).
- Each person has:
  - Name
  - Photo / avatar
  - Net worth
  - Default currency (USD by default)
- The main screen displays:
  - The current remaining fortune (fixed at the top)
  - A scrollable list of purchasable items
- Each item has:
  - Name
  - Description (optional)
  - Cost
  - Icon or image
- When the user buys an item:
  - The fortune decreases
  - A basic animation is triggered
  - The item count increases (if applicable)

---

## 3. Functional Requirements
### Current (Static Data)
- All data is local and static (no backend for now)
- Predefined list of:
  - Famous wealthy people
  - Purchasable items
- Currency defaults to USD
- Language defaults to English

### Configurable Features
- Ability to:
  - Change selected person
  - Reset spending
  - Switch language
  - Switch currency (conversion logic can be simple or mocked)

---

## 4. Future Backend Vision (Not Implemented Yet)
The architecture should allow easy migration to a backend where:
- Wealthy people are configurable
- Fortunes can be updated
- Items and prices are managed remotely
- Localization strings can be delivered dynamically

Backend could be:
- Firebase
- REST API
- Simple admin panel

⚠️ For now, **DO NOT implement backend logic**, but:
- Keep models clean
- Avoid hard-coding logic into UI
- Use separation of concerns

---

## 5. Technical Stack
- Framework: Flutter (latest stable)
- Language: Dart
- State Management:
  - Simple (`setState`) initially
  - Must be easy to migrate to Riverpod or Bloc
- Animations:
  - Built-in Flutter animations only
  - Prefer `AnimatedContainer`, `TweenAnimationBuilder`
- Assets:
  - Local images and icons
- No heavy third-party dependencies

---

## 6. Performance Goals
- App size should be as small as possible
- Avoid unnecessary packages
- UI must remain smooth even with frequent state updates
- Favor const widgets where possible

---

## 7. Suggested Folder Structure
lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/
│   ├── theme/
│   └── utils/
├── features/
│   ├── people/
│   │   ├── models/
│   │   ├── data/
│   │   └── ui/
│   ├── items/
│   │   ├── models/
│   │   ├── data/
│   │   └── ui/
│   └── simulator/
│       ├── state/
│       ├── ui/
│       └── widgets/
├── l10n/
│   └── app_en.arb
│   └── app_es.arb

---

## 8. Coding Guidelines
- Keep widgets small and reusable
- Avoid business logic inside UI widgets
- Prefer immutable models
- Favor readability over premature optimization
- Write code as if the app will scale

---

## 9. UX Notes
- Fortune display must always be visible at the top
- Large numbers should be formatted (1,000,000,000)
- Buying items should feel responsive and satisfying
- No complex animations, just clean and smooth feedback

---

## 10. Non-Goals (For Now)
- No authentication
- No real payments
- No ads initially
- No backend calls

---

## 11. Development Philosophy
This app should feel:
- Lightweight
- Instant
- Intuitive
- Slightly fun but not childish

Avoid overengineering.
Build a solid base that can grow.
