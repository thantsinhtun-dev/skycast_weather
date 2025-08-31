import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skycast_weather/domain/entities/weather_entity/weather_entity.dart';

import '../repositories/weather_repository.dart';

final getWeatherByCityUseCaseProvider = Provider<GetWeatherByCityUseCase>((ref) {
  return GetWeatherByCityUseCase(ref.read(weatherRepositoryProvider));
});

class GetWeatherByCityUseCase {
  final WeatherRepository repository;

  GetWeatherByCityUseCase(this.repository);

  Future<WeatherEntity> execute(String city) {
    return repository.getWeatherByCityName(city);
  }
}
