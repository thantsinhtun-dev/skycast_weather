class ApiConst {
  static String get baseUrl => "https://api.openweathermap.org/data/2.5";
  static const String baseGeoUrl = 'https://api.openweathermap.org/geo/1.0';

  /// Store for tempory use, should be moved to secure storage
  static String get apiKey => "ca1310ba7377657d618479fcf07137dd";

  static String getIconPath(String code) =>
      "https://openweathermap.org/img/wn/$code@2x.png";

  static String getWeatherByCity() => "/weather";

  static String getForecastWeatherByCity() => "/forecast";

  static String searchCityListByName() => "$baseGeoUrl/direct";
}
