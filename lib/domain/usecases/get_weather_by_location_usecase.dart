import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skycast_weather/domain/entities/weather_entity/weather_entity.dart';

import '../repositories/weather_repository.dart';

final getWeatherByLocationUseCaseProvider = Provider<GetWeatherByLocationUseCase>((ref) {
  return GetWeatherByLocationUseCase(ref.read(weatherRepositoryProvider));
});

class GetWeatherByLocationUseCase {
  final WeatherRepository repository;

  GetWeatherByLocationUseCase(this.repository);

  Future<WeatherEntity> execute(double lat, double lon) {
    return repository.getWeatherByLocation(lat, lon);
  }
}
