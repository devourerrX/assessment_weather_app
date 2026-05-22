# Weather Forecast App

A simple Flutter weather application that allows users to search for a city and view live weather information along with a detailed forecast.

This project was built using Flutter and Dart as part of a Flutter internship assignment. The application uses the Open-Meteo API for fetching real-time weather and forecast data without requiring any API key.

## Features

- Search weather by city name
- Display current temperature and weather condition
- View humidity and wind speed
- Upcoming days forecast with minimum and maximum temperatures
- Pull-to-refresh support
- Simple and clean UI
- Splash screen
- Responsive layout

## Tech Stack

- Flutter
- Dart
- REST APIs
- Open-Meteo API
- HTTP package

## Project Structure

```text
lib/
├── models/
├── screens/
├── services/
└── main.dart
```

## API Used

### Geocoding API
Used to convert city names into latitude and longitude coordinates.

Example:

```text
https://geocoding-api.open-meteo.com/v1/search?name=Delhi&count=1
```

### Weather Forecast API
Used to fetch current weather and upcoming forecast data.

Example:

```text
https://api.open-meteo.com/v1/forecast
```

## How It Works

1. User enters a city name
2. The app calls the Geocoding API
3. Latitude and longitude are received
4. Using those coordinates, the Weather API is called
5. Weather data is parsed and displayed on the UI
6. Users can navigate to the detailed forecast screen

## Screens

### Home Screen
- Search city
- View current temperature
- View weather condition
- Navigate to detailed forecast

### Detail Screen
- Humidity
- Wind speed
- Daily forecast
- Pull-to-refresh

## Installation

Clone the repository:

```bash
git clone YOUR_REPOSITORY_LINK
```

Install dependencies:

```bash
flutter pub get
```

Run the app:

```bash
flutter run
```

Build APK:

```bash
flutter build apk --release
```

## Learning Outcomes

This project helped in understanding:
- REST API integration
- JSON parsing
- Async and Await
- Flutter navigation
- State management using setState
- Folder structuring in Flutter
- Responsive UI building
