import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skycast_weather/data/datasources/api_const.dart';
import 'package:skycast_weather/data/datasources/dio/dio_provider.dart';
import 'package:skycast_weather/data/models/responses/weather_forecast_response.dart';
import 'package:skycast_weather/data/models/responses/weather_response.dart';

import 'base_api_service.dart';

final weatherApiService = Provider<WeatherApiService>((ref) {
  return WeatherApiService(ref.read(dioProvider));
});

class WeatherApiService extends BaseApiService {
  WeatherApiService(Dio dio) : super(dio: dio);

  Future<WeatherResponse> getWeatherByCityName(String cityName) {
    return postServerCall(
      WeatherResponse(),
      ApiConst.getWeatherByCity(),
      queryParameters: {'q': cityName, 'appid': ApiConst.apiKey, 'units': 'metric'},
    );
  }

  Future<WeatherForecastResponse> getForecastWeatherByCityName(String cityName) {
    return postServerCall(
      WeatherForecastResponse(),
      ApiConst.getForecastWeatherByCity(),
      queryParameters: {'q': cityName, 'appid': ApiConst.apiKey, 'units': 'metric'},
    );
  }

  Future<WeatherResponse> getWeatherByLocation(double lat, double lon) {
    return postServerCall(
      WeatherResponse(),
      ApiConst.getWeatherByCity(),
      queryParameters: {
        'lat': lat,
        'lon': lon,
        'appid': ApiConst.apiKey,
        'units': 'metric',
      },
    );
  }

  Future<WeatherForecastResponse> getForecastWeatherByLocation(double lat, double lon) {
    return postServerCall(
      WeatherForecastResponse(),
      ApiConst.getForecastWeatherByCity(),
      queryParameters: {
        'lat': lat,
        'lon': lon,
        'appid': ApiConst.apiKey,
        'units': 'metric',
      },
    );
  }
}
