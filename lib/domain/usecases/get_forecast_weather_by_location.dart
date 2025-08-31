import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skycast_weather/domain/entities/weather_entity/weather_entity.dart';

import '../repositories/weather_repository.dart';

final getForecastWeatherByLocationUseCase = Provider<GetForecastWeatherByLocationUseCase>(
  (ref) {
    return GetForecastWeatherByLocationUseCase(ref.read(weatherRepositoryProvider));
  },
);

class GetForecastWeatherByLocationUseCase {
  final WeatherRepository repository;

  GetForecastWeatherByLocationUseCase(this.repository);

  Future<List<WeatherEntity>> execute(double lat, double lon) {
    return repository.getForecastWeatherByLocation(lat, lon);
  }
}
