import 'package:timeago/timeago.dart' as timeago;

class DateTimeManager {
  DateTimeManager._();
  static String getCurrentDateTime() {
    return DateTime.now().toString();
  }

  static String formatDateTime(String dateTime) {
    if(dateTime .isNotEmpty) {
      DateTime dateTimeObj = DateTime.parse(dateTime);
      return timeago.format(dateTimeObj);
    }
    return '';
  }
}
