import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:skycast_weather/data/datasources/dio/error_handler.dart';
import 'package:skycast_weather/domain/entities/weather_entity/weather_entity.dart';
import 'package:skycast_weather/domain/usecases/get_forecast_weather_by_city_usecase.dart';
import 'package:skycast_weather/domain/usecases/get_forecast_weather_by_location.dart';
import 'package:skycast_weather/domain/usecases/get_weather_by_city_usecase.dart';
import 'package:skycast_weather/domain/usecases/get_weather_by_location_usecase.dart';
import 'package:skycast_weather/presentation/home/providers/home_provider.dart';

import '../helper/test_helper.mocks.dart';

void main() {
  late ProviderContainer container;
  late MockGetWeatherByCityUseCase mockGetWeatherByCityUseCase;
  late MockGetForecastWeatherByCityUseCase mockGetForecastWeatherByCityUseCase;
  late MockGetWeatherByLocationUseCase mockGetWeatherByLocationUseCase;
  late MockGetForecastWeatherByLocationUseCase mockGetForecastWeatherByLocationUseCase;

  setUp(() {
    mockGetWeatherByCityUseCase = MockGetWeatherByCityUseCase();
    mockGetForecastWeatherByCityUseCase = MockGetForecastWeatherByCityUseCase();
    mockGetWeatherByLocationUseCase = MockGetWeatherByLocationUseCase();
    mockGetForecastWeatherByLocationUseCase = MockGetForecastWeatherByLocationUseCase();

    container = ProviderContainer(
      overrides: [
        getWeatherByCityUseCaseProvider.overrideWithValue(mockGetWeatherByCityUseCase),
        getForecastWeatherByCityUseCase.overrideWithValue(
          mockGetForecastWeatherByCityUseCase,
        ),
        getWeatherByLocationUseCaseProvider.overrideWithValue(
          mockGetWeatherByLocationUseCase,
        ),
        getForecastWeatherByLocationUseCase.overrideWithValue(
          mockGetForecastWeatherByLocationUseCase,
        ),
      ],
    );
  });

  tearDown(() {
    container.dispose();
  });

  test('initial state should be correct', () {
    final state = container.read(homeProvider);
    expect(state.status, equals(HomeStatus.initial));
    expect(state.weather, equals(const WeatherEntity()));
    expect(state.forecastWeathers, isEmpty);
    expect(state.errorMessage, isEmpty);
  });

  group('fetchWeatherByCity', () {
    test('should update state with weather data when successful', () async {
      final weather = WeatherEntity(cityName: 'Yangon');
      final forecastWeathers = [WeatherEntity(cityName: 'Yangon')];

      when(
        mockGetWeatherByCityUseCase.execute('Yangon'),
      ).thenAnswer((_) async => weather);
      when(
        mockGetForecastWeatherByCityUseCase.execute('Yangon'),
      ).thenAnswer((_) async => forecastWeathers);

      final notifier = container.read(homeProvider.notifier);
      await notifier.fetchWeatherByCity('Yangon');

      expect(container.read(homeProvider).status, equals(HomeStatus.loaded));
      expect(container.read(homeProvider).weather, equals(weather));
      expect(container.read(homeProvider).forecastWeathers, equals(forecastWeathers));
    });
    //
    test('should update state with error when exception occurs', () async {
      when(
        mockGetWeatherByCityUseCase.execute('Yangon'),
      ).thenThrow(ErrorHandler.otherException("Error occurred"));

      final notifier = container.read(homeProvider.notifier);
      await notifier.fetchWeatherByCity('Yangon');

      expect(container.read(homeProvider).status, equals(HomeStatus.error));
      expect(container.read(homeProvider).errorMessage, isNotEmpty);
    });
  });

  group('fetchWeatherByLocation', () {
    test('should update state with weather data when successful', () async {
      final weather = WeatherEntity(cityName: 'Yangon');
      final forecastWeathers = [WeatherEntity(cityName: 'Yangon')];
      const lat = 16.8661;
      const lon = 96.1951;

      when(
        mockGetWeatherByLocationUseCase.execute(lat, lon),
      ).thenAnswer((_) async => weather);
      when(
        mockGetForecastWeatherByLocationUseCase.execute(lat, lon),
      ).thenAnswer((_) async => forecastWeathers);

      final notifier = container.read(homeProvider.notifier);
      await notifier.fetchWeatherByLocation(lat, lon);

      expect(container.read(homeProvider).status, equals(HomeStatus.loaded));
      expect(container.read(homeProvider).weather, equals(weather));
      expect(container.read(homeProvider).forecastWeathers, equals(forecastWeathers));
    });

    test('should update state with error when exception occurs', () async {
      const lat = 16.8661;
      const lon = 96.1951;

      when(
        mockGetWeatherByLocationUseCase.execute(lat, lon),
      ).thenThrow(ErrorHandler.otherException('Error occurred'));

      final notifier = container.read(homeProvider.notifier);
      await notifier.fetchWeatherByLocation(lat, lon);

      expect(container.read(homeProvider).status, equals(HomeStatus.error));
      expect(container.read(homeProvider).errorMessage, isNotEmpty);
    });
  });
}
