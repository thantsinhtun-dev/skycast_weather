import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:skycast_weather/utils/date_utils.dart';

void main() {
  group('DateTimeUtils.getRelativeDay Tests', () {
    test('should return "Today" for current date', () {
      // Arrange
      final now = DateTime.now();
      final todayString = now.toString();

      // Act
      final result = DateTimeUtils.getRelativeDay(todayString);

      // Assert
      expect(result, 'Today');
    });

    test('should return "Tomorrow" for next day', () {
      // Arrange
      final tomorrow = DateTime.now().add(const Duration(days: 1));
      final tomorrowString = tomorrow.toString();

      // Act
      final result = DateTimeUtils.getRelativeDay(tomorrowString);

      // Assert
      expect(result, 'Tomorrow');
    });

    test('should return day name for other days', () {
      // Arrange
      final futureDate = DateTime.now().add(const Duration(days: 3));
      final futureDateString = futureDate.toString();

      // Act
      final result = DateTimeUtils.getRelativeDay(futureDateString);

      // Assert
      expect(result, DateFormat('EEEE').format(futureDate));
    });

    test('should return empty string for invalid date', () {
      // Arrange
      const invalidDate = 'invalid-date';

      // Act
      final result = DateTimeUtils.getRelativeDay(invalidDate);

      // Assert
      expect(result, '');
    });
  });
}
