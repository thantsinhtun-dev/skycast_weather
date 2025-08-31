import 'package:intl/intl.dart';
import 'package:skycast_weather/domain/entities/forecast_date_entity/forecast_date_entity.dart';

class DateTimeUtils {
  static String getCurrentDateTime() {
    final now = DateTime.now();
    final formatter = DateFormat('E, dd MMM');
    return formatter.format(now);
  }

  static List<ForecastDateEntity> getForecastDates() {
    final now = DateTime.now();
    final formatter = DateFormat('yyyy-MM-dd');

    return List.generate(5, (i) {
      final date = now.add(Duration(days: i));
      return ForecastDateEntity(
        dateTime: date,
        dateDesc: formatter.format(date),
        timeDesc: "", // you can fill this later if needed
      );
    });
  }

  static String getDateDesc(String dateTime) {
    final date = DateTime.parse(dateTime); //2025-08-31 18:00:00
    final formatter = DateFormat('yyyy-MM-dd');
    return formatter.format(date);
  }

  static String getTimeDesc(String dateTime) {
    final date = DateTime.parse(dateTime); //2025-08-31 18:00:00
    final timeFormatter = DateFormat("hh:mm a");
    return timeFormatter.format(date);
  }

  static String getRelativeDay(String dateString) {
    final inputDate = DateTime.parse(dateString).toLocal();
    try {
      final now = DateTime.now().toLocal();
      final diff = inputDate.difference(now);

      if (diff.inDays == 0) {
        return "Today";
      } else if (diff.inDays == 1) {
        return "Tomorrow";
      } else {
        final formatter = DateFormat('EEEE');
        return formatter.format(inputDate);
      }
    } catch (e) {
      return '';
    }
  }
}
