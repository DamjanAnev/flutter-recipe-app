# Recipe App – Flutter Lab 2

A Flutter application for browsing food categories and discovering recipes using [TheMealDB API](https://www.themealdb.com/api.php).

## Features

- **Browse Categories:** View all available food categories with images and descriptions.
- **Search Categories:** Find categories by name.
- **Browse Meals:** Explore meals within a selected category using a grid layout.
- **Search Meals:** Search for meals by name.
- **Recipe Details:** View recipe images, names, ingredients, measurements, and preparation instructions.
- **YouTube Integration:** Open YouTube recipe videos when available.
- **Random Recipe:** Discover a random recipe using the shuffle button in the AppBar.

## Technologies Used

- Flutter
- Dart
- TheMealDB API
- HTTP package
- URL Launcher

## API Endpoints

| Functionality | Endpoint |
|---|---|
| Categories | `categories.php` |
| Meals by category | `filter.php?c={category}` |
| Search meals | `search.php?s={query}` |
| Recipe details | `lookup.php?i={id}` |
| Random recipe | `random.php` |

## Project Structure

```text
lib/
├── main.dart
├── models/
│   ├── categories.dart
│   ├── meal_details.dart
│   └── meal_summary.dart
├── screens/
│   ├── home.dart
│   ├── meals.dart
│   └── meal_details.dart
├── services/
│   └── api_service.dart
└── widgets/
    ├── category_card.dart
    └── meal_card.dart
```

## Getting Started

1. Clone the repository:

   ```bash
   git clone [REPOSITORY_URL]
   ```

2. Navigate to the project directory:

   ```bash
   cd lab2_223173
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Run the application:

   ```bash
   flutter run
   ```

## Screenshots

Application screenshots are available in the `screenshots/` directory.

## Author

**Damjan Anev**

Student Index: **223173**

## API Attribution

Recipe data and images are provided by [TheMealDB](https://www.themealdb.com/).