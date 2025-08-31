import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/weather_api_service.dart';
import '../../data/repositories/weather_repository_impl.dart';
import '../entities/weather_entity/weather_entity.dart';

final weatherRepositoryProvider = Provider<WeatherRepository>((ref) {
  return WeatherRepositoryImpl(weatherApiService: ref.read(weatherApiService));
});

abstract class WeatherRepository {
  Future<WeatherEntity> getWeatherByCityName(String cityName);
  Future<List<WeatherEntity>> getForecastWeatherByCityName(String cityName);
  Future<WeatherEntity> getWeatherByLocation(double lat, double lon);
  Future<List<WeatherEntity>> getForecastWeatherByLocation(double lat, double lon);
}
