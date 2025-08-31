import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../domain/entities/forecast_date_entity/forecast_date_entity.dart';
import '../../../domain/entities/weather_entity/weather_entity.dart';
import '../../../utils/date_utils.dart';
import 'home_provider.dart';

part 'forecast_date_provider.freezed.dart';
part 'forecast_date_provider.g.dart';

@freezed
abstract class ForecastDateState with _$ForecastDateState {
  const ForecastDateState._();

  const factory ForecastDateState({
    @Default([]) List<ForecastDateEntity> forecastDates,
    @Default(ForecastDateEntity()) ForecastDateEntity selectedForecastDate,
    @Default([]) List<WeatherEntity> filteredForecastWeathers,
  }) = _ForecastDateState;
}

@riverpod
class ForecastDate extends _$ForecastDate {
  @override
  ForecastDateState build() {
    final forecastDates = DateTimeUtils.getForecastDates();
    return ForecastDateState(
      forecastDates: forecastDates,
      selectedForecastDate: forecastDates.first,
    );
  }

  void onChangeSelectedDate(ForecastDateEntity dateEntity) {
    state = state.copyWith(selectedForecastDate: dateEntity);
  }
}

@riverpod
List<WeatherEntity> filterForecastWeathers(Ref ref) {
  final currentDate = ref.watch(
    forecastDateProvider.select((state) => state.selectedForecastDate),
  );
  final allWeathers = ref.watch(homeProvider.select((state) => state.forecastWeathers));

  return allWeathers.where((weather) {
    final weatherDate = DateTimeUtils.getDateDesc(weather.dateTime);
    final currentDateDesc = currentDate.dateDesc;
    return weatherDate == currentDateDesc;
  }).toList();
}
