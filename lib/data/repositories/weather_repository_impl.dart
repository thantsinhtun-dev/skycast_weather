import 'package:skycast_weather/data/datasources/weather_api_service.dart';
import 'package:skycast_weather/data/mapper/weather_mapper.dart';
import 'package:skycast_weather/domain/entities/weather_entity/weather_entity.dart';

import '../../domain/repositories/weather_repository.dart';
import '../datasources/dio/error_handler.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherApiService weatherApiService;
  WeatherRepositoryImpl({required this.weatherApiService});
  @override
  Future<WeatherEntity> getWeatherByCityName(String cityName) async {
    try {
      final result = await weatherApiService.getWeatherByCityName(cityName);
      return WeatherMapper().toEntity(result);
    } catch (e) {
      throw mapToErrorHandler(e);
    }
  }

  @override
  Future<List<WeatherEntity>> getForecastWeatherByCityName(String cityName) async {
    try {
      final result = await weatherApiService.getForecastWeatherByCityName(cityName);
      return result.list?.map((e) => WeatherMapper().toEntity(e)).toList() ?? [];
    } catch (e) {
      throw mapToErrorHandler(e);
    }
  }

  @override
  Future<List<WeatherEntity>> getForecastWeatherByLocation(double lat, double lon) async {
    try {
      final result = await weatherApiService.getForecastWeatherByLocation(lat, lon);
      return result.list?.map((e) => WeatherMapper().toEntity(e)).toList() ?? [];
    } catch (e) {
      throw mapToErrorHandler(e);
    }
  }

  @override
  Future<WeatherEntity> getWeatherByLocation(double lat, double lon) async {
    try {
      final result = await weatherApiService.getWeatherByLocation(lat, lon);
      return WeatherMapper().toEntity(result);
    } catch (e) {
      throw mapToErrorHandler(e);
    }
  }
}
