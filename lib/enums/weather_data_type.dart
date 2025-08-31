import 'package:skycast_weather/core/app_images.dart';

enum WeatherDataType {
  humidity,
  pressure,
  visibility,
  feelsLike;

  String get title {
    switch (this) {
      case WeatherDataType.humidity:
        return 'Humidity';
      case WeatherDataType.pressure:
        return 'Pressure';
      case WeatherDataType.visibility:
        return 'Visibility';
      case WeatherDataType.feelsLike:
        return 'Feels Like';
    }
  }

  String get unit {
    switch (this) {
      case WeatherDataType.humidity:
        return '%';
      case WeatherDataType.pressure:
        return 'hPa';
      case WeatherDataType.visibility:
        return 'km';
      case WeatherDataType.feelsLike:
        return '°C';
    }
  }

  String get icon {
    switch (this) {
      case WeatherDataType.humidity:
        return AppImages.icHumidity;
      case WeatherDataType.pressure:
        return AppImages.icWind;
      case WeatherDataType.visibility:
        return AppImages.icVisibility;
      case WeatherDataType.feelsLike:
        return AppImages.icTemperature;
    }
  }
}
