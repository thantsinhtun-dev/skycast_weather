import 'package:dio/dio.dart';
import 'package:mockito/annotations.dart';
import 'package:skycast_weather/data/datasources/weather_api_service.dart';
import 'package:skycast_weather/domain/repositories/weather_repository.dart';
import 'package:skycast_weather/domain/usecases/get_city_list_by_cityname_usecase.dart';
import 'package:skycast_weather/domain/usecases/get_forecast_weather_by_city_usecase.dart';
import 'package:skycast_weather/domain/usecases/get_forecast_weather_by_location.dart';
import 'package:skycast_weather/domain/usecases/get_weather_by_city_usecase.dart';
import 'package:skycast_weather/domain/usecases/get_weather_by_location_usecase.dart';

@GenerateMocks([
  Dio,
  WeatherApiService,
  WeatherRepository,
  GetCityListByCityNameUseCase,
  GetWeatherByCityUseCase,
  GetForecastWeatherByCityUseCase,
  GetWeatherByLocationUseCase,
  GetForecastWeatherByLocationUseCase,
])
void main() {}
