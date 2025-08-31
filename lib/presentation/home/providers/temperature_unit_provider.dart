import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:skycast_weather/enums/temperature_unit_type.dart';

part 'temperature_unit_provider.g.dart';

@Riverpod(keepAlive: true)
class TemperatureUnit extends _$TemperatureUnit {
  @override
  TempUnitType build() {
    return TempUnitType.celsius;
  }

  void toggleUnit() {
    if (state == TempUnitType.celsius) {
      state = TempUnitType.fahrenheit;
    } else {
      state = TempUnitType.celsius;
    }
  }
}
