import 'package:skycast_weather/enums/temperature_unit_type.dart';

class Utils {
  static String getTemperatureByUnit(double tempInCelsius, TempUnitType unitType) {
    switch (unitType) {
      case TempUnitType.celsius:
        return tempInCelsius.toStringAsFixed(2);
      case TempUnitType.fahrenheit:
        double tempInFahrenheit = (tempInCelsius * 9 / 5) + 32;
        return tempInFahrenheit.toStringAsFixed(2);
    }
  }
}
