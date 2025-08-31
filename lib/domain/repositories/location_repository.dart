import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skycast_weather/data/datasources/location_api_service.dart';
import 'package:skycast_weather/domain/entities/city_entity/city_entity.dart';

import '../../data/repositories/location_repository_impl.dart';

final locationRepositoryProvider = Provider<LocationRepository>((ref) {
  return LocationRepositoryImpl(locationApiService: ref.read(locationApiService));
});

abstract class LocationRepository {
  Future<List<CityEntity>> getCityListByName(String cityName);
}
