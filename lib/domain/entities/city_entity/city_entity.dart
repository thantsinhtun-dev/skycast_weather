import 'package:freezed_annotation/freezed_annotation.dart';

part 'city_entity.freezed.dart';

@freezed
abstract class CityEntity with _$CityEntity {
  const CityEntity._();

  const factory CityEntity({
    @Default("") String name,
    @Default("") String state,
    @Default("") String country,
    @Default(0.0) double lat,
    @Default(0.0) double long,
  }) = _CityEntity;
}
