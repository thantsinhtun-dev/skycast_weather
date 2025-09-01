import 'package:flutter_test/flutter_test.dart';
import 'package:skycast_weather/enums/temperature_unit_type.dart';
import 'package:skycast_weather/utils/utils.dart';

void main() {
  group('Utils Temperature Conversion Tests', () {
    test('should return correct celsius value', () {
      // Arrange
      double tempInCelsius = 25.0;

      // Act
      String result = Utils.getTemperatureByUnit(tempInCelsius, TempUnitType.celsius);

      // Assert
      expect(result, '25.00');
    });

    test('should convert celsius to fahrenheit correctly', () {
      // Arrange
      double tempInCelsius = 0.0;

      // Act
      String result = Utils.getTemperatureByUnit(tempInCelsius, TempUnitType.fahrenheit);

      // Assert
      expect(result, '32.00');
    });

    test('should handle negative celsius values', () {
      // Arrange
      double tempInCelsius = -10.0;

      // Act
      String result = Utils.getTemperatureByUnit(tempInCelsius, TempUnitType.fahrenheit);

      // Assert
      expect(result, '14.00');
    });

    test('should handle decimal celsius values', () {
      // Arrange
      double tempInCelsius = 37.5;

      // Act
      String result = Utils.getTemperatureByUnit(tempInCelsius, TempUnitType.fahrenheit);

      // Assert
      expect(result, '99.50');
    });
  });
}
