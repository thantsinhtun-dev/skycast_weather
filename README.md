# SkyCase Weather App

A Flutter weather application that provides real-time weather information and forecasts.

## Features

- Real-time weather data
- 7-day weather forecast
- Location-based weather updates
- Detailed weather information (temperature, humidity, wind speed, etc.)
- Beautiful and intuitive UI

## Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- Android Studio / VS Code
- Android SDK (for Android development)
- Xcode (for iOS development)

## Getting Started

1. Clone the repository:
   ```git clone https://github.com/thantsinhtun-dev/skycast_weather.git```

2. Navigate to project directory:
   ```cd skycast_weather```

3. Install dependencies:
   ```flutter pub get```

4. Run build_runner (for code generation):
   ```flutter pub run build_runner build```

   For continuous code generation during development:
   ```flutter pub run build_runner watch```

5. Run the app:
   ```flutter run```

## Weather API Integration

This project uses the OpenWeatherMap API to fetch real-time weather data. The API provides comprehensive weather information including current conditions, forecasts, and various meteorological parameters.

### API Setup

1. Sign up for a free API key at [OpenWeatherMap](https://openweathermap.org/api)
2. Add your API key to the project:
   - Copy the api from the OpenWeatherMap website.
   - Open the `lib/data/datasources/api_const.dart` file.
   - Replace the placeholder text with your actual API key:
