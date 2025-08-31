import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skycast_weather/domain/entities/weather_entity/weather_entity.dart';

import '../repositories/weather_repository.dart';

final getForecastWeatherByCityUseCase = Provider<GetForecastWeatherByCityUseCase>((ref) {
  return GetForecastWeatherByCityUseCase(ref.read(weatherRepositoryProvider));
});

class GetForecastWeatherByCityUseCase {
  final WeatherRepository repository;

  GetForecastWeatherByCityUseCase(this.repository);

  Future<List<WeatherEntity>> execute(String city) {
    return repository.getForecastWeatherByCityName(city);
  }
}
