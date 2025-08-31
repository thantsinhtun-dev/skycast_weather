import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:skycast_weather/domain/entities/weather_entity/weather_data_entity.dart';

part 'weather_entity.freezed.dart';

@freezed
abstract class WeatherEntity with _$WeatherEntity {
  const WeatherEntity._();

  const factory WeatherEntity({
    @Default("") String humidity,
    @Default("") String pressure,
    @Default("") String visibility,
    @Default("") String feelLike,
    @Default("") String cityName,
    @Default("") String dateTime,
    @Default("") String windSpeed,
    @Default(0) int windDegree,
    @Default(0.0) double temperature,

    @Default(WeatherDataEntity()) WeatherDataEntity weatherData,
  }) = _WeatherEntity;
}
