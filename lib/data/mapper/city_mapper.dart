import 'package:skycast_weather/data/models/responses/city_response.dart';
import 'package:skycast_weather/domain/entities/city_entity/city_entity.dart';

import 'base_mapper.dart';

class CityMapper extends BaseMapper<CityResponse, CityEntity> {
  @override
  CityEntity toEntity(CityResponse model) {
    return CityEntity(
      name: model.name ?? "",
      state: model.state ?? "",
      country: model.country ?? "",
      lat: model.lat ?? 0.0,
      long: model.lon ?? 0.0,
    );
  }

  @override
  CityResponse toModel(CityEntity entity) {
    return CityResponse(
      name: entity.name,
      state: entity.state,
      country: entity.country,
      lat: entity.lat,
      lon: entity.long,
    );
  }
}
