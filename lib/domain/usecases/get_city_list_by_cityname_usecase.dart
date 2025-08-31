import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skycast_weather/domain/entities/city_entity/city_entity.dart';
import 'package:skycast_weather/domain/repositories/location_repository.dart';

final getWeatherByCityUseCaseProvider = Provider<GetCityListByCityNameUseCase>((ref) {
  return GetCityListByCityNameUseCase(ref.read(locationRepositoryProvider));
});

class GetCityListByCityNameUseCase {
  final LocationRepository repository;

  GetCityListByCityNameUseCase(this.repository);

  Future<List<CityEntity>> execute(String city) {
    return repository.getCityListByName(city);
  }
}
