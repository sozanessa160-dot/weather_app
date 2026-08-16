# Weather App

A Flutter weather application with Clean Architecture, bilingual support (Arabic / English), and a rich set of smart features.

## Features

- **Current weather** with animated gradients and weather icons
- **Hourly and 7-day forecast** with temperature range bars
- **Search** for any city + recent searches + favorites
- **Smart tip card** (heat, cold, rain, snow, UV, wind, good weather)
- **UV index** with smart color-coded labels
- **Sun path animation** with live progress and daylight length
- **Extended details** (feels like, humidity, wind, wind direction, UV, rain probability, precipitation, cloud cover, pressure, dew point, visibility, sunrise/sunset)
- **Multiple weather alerts**
- **Live clock** and localized dates
- **Language toggle** (العربية / English)
- **Unit toggles** (Celsius/Fahrenheit, km/h/mph)
- **Auto refresh** every 30 minutes
- **Share** current weather as text
- **Device preview**: pick a device (iPhone, Galaxy, …), resize, rotate and test the UI at different screen sizes — handy when running on the web

## Tech Stack

| Layer        | Tech                                   |
|--------------|----------------------------------------|
| State        | flutter_bloc (Cubit)                   |
| Routing      | go_router                              |
| Localization | easy_localization (ar / en)            |
| Networking   | dio                                    |
| Location     | geolocator                             |
| Sharing      | share_plus                             |
| Storage      | shared_preferences                     |
| Device Preview | device_preview                      |

## Architecture

The project follows a feature-first **Clean Architecture**:

```
lib/
├── core/            # config, network, router, storage, theme, widgets
├── features/
│   └── weather/
│       ├── data/        # models, datasources, repositories
│       ├── domain/      # entities, usecases
│       └── presentation # screens, cubits, widgets
└── generated/       # generated localization keys
```

## Getting Started

### Prerequisites

- Flutter SDK (3.0 or later)

### Setup

1. Get the dependencies:

   ```bash
   flutter pub get
   ```

2. The weather data comes from the **VisualCrossing** API. Add your API key in:

   ```bash
   lib/core/config/constants/app_constants.dart
   ```

   ```dart
   static const String apiKey = 'YOUR_API_KEY';
   ```

### Run

```bash
flutter run
```

To run on a specific device:

```bash
flutter run -d chrome      # web
flutter run -d windows     # desktop
flutter run -d <device>    # any connected device
```

### Tests

```bash
flutter analyze
flutter test
```

## Translations

Translation files live in `assets/translations/`:

- `ar.json` — Arabic
- `en.json` — English

After adding new keys, regenerate the typed constants with the easy_localization generator, or keep the keys in sync with the `local_keys.g.dart` file.
