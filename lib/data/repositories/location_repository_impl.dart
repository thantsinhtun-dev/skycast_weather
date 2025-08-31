import 'package:skycast_weather/data/datasources/location_api_service.dart';
import 'package:skycast_weather/data/mapper/city_mapper.dart';

import '../../domain/entities/city_entity/city_entity.dart';
import '../../domain/repositories/location_repository.dart';
import '../datasources/dio/error_handler.dart';

class LocationRepositoryImpl implements LocationRepository {
  final LocationApiService locationApiService;

  LocationRepositoryImpl({required this.locationApiService});

  @override
  Future<List<CityEntity>> getCityListByName(String cityName) async {
    try {
      final result = await locationApiService.getWeatherByCityName(cityName);
      return result.cityList?.map((e) => CityMapper().toEntity(e)).toList() ?? [];
    } catch (e) {
      throw mapToErrorHandler(e);
    }
  }
}
