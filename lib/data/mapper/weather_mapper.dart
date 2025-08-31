import 'package:skycast_weather/data/mapper/weather_data_mapper.dart';
import 'package:skycast_weather/utils/metric_utils.dart';

import '../../domain/entities/weather_entity/weather_entity.dart';
import '../models/responses/weather_response.dart';
import 'base_mapper.dart';

class WeatherMapper extends BaseMapper<WeatherResponse, WeatherEntity> {
  @override
  WeatherEntity toEntity(WeatherResponse model) {
    return WeatherEntity(
      humidity: (model.main?.humidity ?? 0).toString(),
      pressure: (model.main?.pressure ?? 0).toString(),
      visibility: MetricUtils.meterToKilometer(model.visibility ?? 0),
      feelLike: (model.main?.feelsLike ?? 0).toString(),
      cityName: model.name ?? "",
      temperature: model.main?.temp ?? 0.0,
      dateTime: model.dateTime ?? "",
      windSpeed: (model.wind?.speed ?? 0.0).toString(),
      windDegree: model.wind?.deg ?? 0,
      weatherData: WeatherDataMapper().toEntity(model.weather ?? Weather()),
    );
  }

  @override
  WeatherResponse toModel(WeatherEntity entity) {
    return WeatherResponse(
      main: Main(
        humidity: int.tryParse(entity.humidity) ?? 0,
        pressure: int.tryParse(entity.pressure) ?? 0,
        feelsLike: double.tryParse(entity.feelLike) ?? 0.0,
        temp: entity.temperature,
      ),
      visibility: int.tryParse(entity.visibility) ?? 0,
      name: entity.cityName,
      weather: WeatherDataMapper().toModel(entity.weatherData),
    );
  }
}
