import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:skycast_weather/domain/entities/city_entity/city_entity.dart';

import '../../../domain/usecases/get_city_list_by_cityname_usecase.dart';

part 'location_provider.freezed.dart';
part 'location_provider.g.dart';

enum LocationStatus { initial, loading, loaded, error, cityNotFound }

@freezed
abstract class LocationState with _$LocationState {
  const LocationState._();

  const factory LocationState({
    @Default([]) List<CityEntity> cities,
    @Default("") String query,
    @Default(LocationStatus.initial) LocationStatus status,
    @Default("") String errorMessage,
  }) = _LocationState;
}

@Riverpod(keepAlive: true)
class Location extends _$Location {
  late GetCityListByCityNameUseCase _getCityListByCityNameUseCase;

  @override
  LocationState build() {
    _getCityListByCityNameUseCase = ref.read(getWeatherByCityUseCaseProvider);
    return const LocationState();
  }

  void fetchCityListByName(String cityName) async {
    state = state.copyWith(status: LocationStatus.loading, query: cityName);
    try {
      final cities = await _getCityListByCityNameUseCase.execute(cityName);
      if (cities.isEmpty) {
        state = state.copyWith(
          errorMessage: "No cities found",
          status: LocationStatus.cityNotFound,
        );
        return;
      }
      state = state.copyWith(cities: cities, status: LocationStatus.loaded);
    } catch (e) {
      state = state.copyWith(errorMessage: e.toString(), status: LocationStatus.error);
    }
  }
}
