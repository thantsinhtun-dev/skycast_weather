import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:skycast_weather/data/datasources/dio/error_handler.dart';
import 'package:skycast_weather/domain/entities/weather_entity/weather_entity.dart';
import 'package:skycast_weather/domain/usecases/get_forecast_weather_by_city_usecase.dart';
import 'package:skycast_weather/domain/usecases/get_forecast_weather_by_location.dart';
import 'package:skycast_weather/domain/usecases/get_weather_by_city_usecase.dart';
import 'package:skycast_weather/domain/usecases/get_weather_by_location_usecase.dart';

part 'home_provider.freezed.dart';
part 'home_provider.g.dart';

enum HomeStatus { initial, loading, loaded, error }

@freezed
abstract class HomeState with _$HomeState {
  const HomeState._();

  const factory HomeState({
    @Default(WeatherEntity()) WeatherEntity weather,
    @Default([]) List<WeatherEntity> forecastWeathers,
    @Default(HomeStatus.initial) HomeStatus status,
    @Default("") String errorMessage,
  }) = _HomeState;
}

@riverpod
class Home extends _$Home {
  late GetWeatherByCityUseCase _getWeatherByCityUseCase;
  late GetForecastWeatherByCityUseCase _getForecastWeatherByCityUseCase;
  late GetForecastWeatherByLocationUseCase _getForecastWeatherByLocationUseCase;
  late GetWeatherByLocationUseCase _getWeatherByLocationUseCase;

  @override
  HomeState build() {
    _getWeatherByCityUseCase = ref.read(getWeatherByCityUseCaseProvider);
    _getForecastWeatherByCityUseCase = ref.read(getForecastWeatherByCityUseCase);
    _getForecastWeatherByLocationUseCase = ref.read(getForecastWeatherByLocationUseCase);
    _getWeatherByLocationUseCase = ref.read(getWeatherByLocationUseCaseProvider);

    return const HomeState();
  }

  Future<void> fetchWeatherByLocation(double lat, double lon) async {
    state = state.copyWith(status: HomeStatus.loading);
    try {
      final results = await Future.wait([
        _getWeatherByLocationUseCase.execute(lat, lon),
        _getForecastWeatherByLocationUseCase.execute(lat, lon),
      ]);
      final weather = results[0] as WeatherEntity;
      final forecastWeathers = results[1] as List<WeatherEntity>;
      state = state.copyWith(
        weather: weather,
        forecastWeathers: forecastWeathers,
        status: HomeStatus.loaded,
      );
    } on ErrorHandler catch (e) {
      state = state.copyWith(errorMessage: e.getErrorMessage(), status: HomeStatus.error);
    }
  }

  Future<void> fetchWeatherByCity(String cityName) async {
    state = state.copyWith(status: HomeStatus.loading);
    try {
      final results = await Future.wait([
        _getWeatherByCityUseCase.execute(cityName),
        _getForecastWeatherByCityUseCase.execute(cityName),
      ]);
      final weather = results[0] as WeatherEntity;
      final forecastWeathers = results[1] as List<WeatherEntity>;

      state = state.copyWith(
        weather: weather,
        forecastWeathers: forecastWeathers,
        status: HomeStatus.loaded,
      );
    } on ErrorHandler catch (e) {
      state = state.copyWith(errorMessage: e.getErrorMessage(), status: HomeStatus.error);
    }
  }
}

@riverpod
WeatherEntity weatherEntity(Ref ref) {
  return ref.watch(homeProvider.select((state) => state.weather));
}
