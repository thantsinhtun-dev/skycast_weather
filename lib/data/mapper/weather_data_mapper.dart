import 'package:skycast_weather/domain/entities/weather_entity/weather_data_entity.dart';

import '../models/responses/weather_response.dart';
import 'base_mapper.dart';

class WeatherDataMapper extends BaseMapper<Weather, WeatherDataEntity> {
  @override
  WeatherDataEntity toEntity(Weather model) {
    return WeatherDataEntity(
      id: model.id?.toString() ?? "",
      main: model.main ?? "",
      description: model.description ?? "",
      iconCode: model.icon ?? "",
    );
  }

  @override
  Weather toModel(WeatherDataEntity entity) {
    return Weather(
      id: int.tryParse(entity.id) ?? 0,
      main: entity.main,
      description: entity.description,
      icon: entity.iconCode,
    );
  }
}
