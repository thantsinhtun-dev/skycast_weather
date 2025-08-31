import 'package:freezed_annotation/freezed_annotation.dart';

part 'weather_data_entity.freezed.dart';

@freezed
abstract class WeatherDataEntity with _$WeatherDataEntity {
  const WeatherDataEntity._();

  const factory WeatherDataEntity({
    @Default("") String id,
    @Default("") String main,
    @Default("") String description,
    @Default("") String iconCode,
  }) = _WeatherDataEntity;
}
