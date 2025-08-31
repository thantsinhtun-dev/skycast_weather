import 'package:freezed_annotation/freezed_annotation.dart';

part 'forecast_date_entity.freezed.dart';

@freezed
abstract class ForecastDateEntity with _$ForecastDateEntity {
  const ForecastDateEntity._();

  const factory ForecastDateEntity({
    @Default(null) DateTime? dateTime,
    @Default("") String dateDesc,
    @Default("") String timeDesc,
  }) = _ForecastDateEntity;
}
