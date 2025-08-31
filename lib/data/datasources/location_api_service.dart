import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skycast_weather/data/models/responses/city_response.dart';

import 'api_const.dart';
import 'base_api_service.dart';
import 'dio/dio_provider.dart';

final locationApiService = Provider<LocationApiService>((ref) {
  return LocationApiService(ref.read(dioProvider));
});

class LocationApiService extends BaseApiService {
  LocationApiService(Dio dio) : super(dio: dio);

  Future<LocationResponse> getWeatherByCityName(String cityName) {
    return getServerCall(
      LocationResponse(),
      ApiConst.searchCityListByName(),
      queryParameters: {'q': cityName, 'appid': ApiConst.apiKey, 'limit': 5},
    );
  }
}
