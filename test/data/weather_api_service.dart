import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:skycast_weather/data/datasources/api_const.dart';
import 'package:skycast_weather/data/datasources/weather_api_service.dart';
import 'package:skycast_weather/data/models/responses/weather_response.dart';

import '../helper/json_reader.dart';
import '../helper/test_helper.mocks.dart';

void main() {
  late MockDio mockDio;
  late WeatherApiService weatherApiService;

  setUp(() {
    mockDio = MockDio();
    mockDio.options = BaseOptions(
      baseUrl: ApiConst.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      responseType: ResponseType.json,
    );
    weatherApiService = WeatherApiService(mockDio);
  });

  const testCityName = "Yangon";
  final weatherQueryParams = {
    'q': testCityName,
    'appid': ApiConst.apiKey,
    'units': 'metric',
  };

  group('get current weather', () {
    test('should return weather model when the response code is 200', () async {
      //arrange
      when(
        mockDio.post('/weather', queryParameters: weatherQueryParams, data: {}),
      ).thenAnswer((_) async {
        final result = Response(
          data: readJson('helper/dummy_data/dummy_weather_response.json'),
          statusCode: 200,
          requestOptions: RequestOptions(),
        );
        return result;
      });

      //act
      final result = await weatherApiService.getWeatherByCityName(testCityName);
      expect(result, isA<WeatherResponse>());

      // assert
    });
  });
}
