import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:skycast_weather/domain/entities/weather_entity/weather_entity.dart';
import 'package:skycast_weather/domain/usecases/get_weather_by_city_usecase.dart';

import '../../helper/test_helper.mocks.dart';

void main() {
  late GetWeatherByCityUseCase useCase;
  late MockWeatherRepository mockRepository;

  setUp(() {
    mockRepository = MockWeatherRepository();
    useCase = GetWeatherByCityUseCase(mockRepository);
  });

  const testCity = 'Yangon';
  final testWeather = const WeatherEntity(
    humidity: "90",
    temperature: 30.0,
    cityName: 'Yangon',
  );

  test('should get weather data for the city from repository', () async {
    // arrange
    when(
      mockRepository.getWeatherByCityName(testCity),
    ).thenAnswer((_) async => testWeather);

    // act
    final result = await useCase.execute(testCity);

    print("result $result");
    // assert
    expect(result, testWeather);
    verify(mockRepository.getWeatherByCityName(testCity));
    verifyNoMoreInteractions(mockRepository);
  });

  test('should throw exception when repository fails', () async {
    // arrange
    final exception = Exception('Failed to fetch weather');
    when(mockRepository.getWeatherByCityName(testCity)).thenThrow(exception);

    // act & assert
    expect(() => useCase.execute(testCity), throwsA(equals(exception)));
    verify(mockRepository.getWeatherByCityName(testCity));
    verifyNoMoreInteractions(mockRepository);
  });
}
