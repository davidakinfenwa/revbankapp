import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // for Color

// Extensions for String
extension StringExtensions on String {
  // Capitalize first letter
  String capitalize() {
    if (this.isEmpty) return this;
    return this[0].toUpperCase() + this.substring(1);
  }

  // Check if String is a valid email
  bool isValidEmail() {
    final emailRegExp = RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
    return emailRegExp.hasMatch(this);
  }



  // Check if String is a valid URL
  bool isValidUrl() {
    final urlRegExp = RegExp(
        r'^(https?|ftp):\/\/[^\s/$.?#].[^\s]*$');
    return urlRegExp.hasMatch(this);
  }

    String formatAmountWithDecimals(String amount) {
  final formatter = NumberFormat("#,##0.00", "en_US");
  return '₦${formatter.format(double.parse(amount))}';
}
}

// Extensions for Color
extension ColorExtensions on Color {
  // Lighten the color
  Color lighten([double amount = .1]) {
    final hsl = HSLColor.fromColor(this);
    final hslLight = hsl.withLightness((hsl.lightness + amount).clamp(0.0, 1.0));
    return hslLight.toColor();
  }

  // Darken the color
  Color darken([double amount = .1]) {
    return lighten(-amount);
  }
}

// Extensions for DateTime
extension DateTimeExtensions on DateTime {
  // Check if the current date is today
  bool isToday() {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  // Check if the current date is in the past
  bool isPast() {
    return this.isBefore(DateTime.now());
  }

  // Format date as a readable string
  String toFormattedString() {
    return "${this.day}/${this.month}/${this.year}";
  }


}


extension DateTimeFormat on DateTime {
  /// Returns the formatted date with a day suffix (e.g., 1st January 2024)
  String toFormattedDateString() {
    final dayWithSuffix = _getDayWithSuffix(this.day);
    final formattedDate = DateFormat("d MMM yyyy").format(this);
    return formattedDate.replaceFirst(this.day.toString(), '$dayWithSuffix');
  }

  /// Returns the formatted time (e.g., 2:30 PM)
  String toFormattedTimeString() {
    return DateFormat("h:mma").format(this).toLowerCase(); // Converts to lowercase if needed
  }

  /// Private helper to add the appropriate suffix to the day
  String _getDayWithSuffix(int day) {
    if (day >= 11 && day <= 13) {
      return "${day}th"; // Special case for 11th, 12th, 13th
    }
    switch (day % 10) {
      case 1:
        return "${day}st";
      case 2:
        return "${day}nd";
      case 3:
        return "${day}rd";
      default:
        return "${day}th";
    }
  }
}



extension TimeFormatter on String {
  /// Converts a time string like "9:00 AM" to "09:00 AM".
  String toFormattedTime() {
    try {
      DateFormat inputFormat = DateFormat("h:mm a");
      DateFormat outputFormat = DateFormat("hh:mm a");
      DateTime parsedTime = inputFormat.parse(this);
      return outputFormat.format(parsedTime);
    } catch (e) {
      // Return the original string if parsing fails
      return this;
    }
  }
}


extension TimeFormatterE on String? {
  /// Converts a time string like "9:00 AM" to "09:00 AM".
  String toFormattedTimeE() {
    if (this == null || this!.isEmpty) return "12:00 AM"; // Default fallback
    try {
      DateFormat inputFormat = DateFormat("h:mm a");
      DateFormat outputFormat = DateFormat("hh:mm a");
      DateTime parsedTime = inputFormat.parse(this!);
      return outputFormat.format(parsedTime);
    } catch (e) {
      // Return the original string or fallback if parsing fails
      return "12:00 AM";
    }
  }
}



extension TimeFormatExtension on String {
  /// Converts a 24-hour time string (e.g., "23:59:00") to a 12-hour format with AM/PM (e.g., "11:59 PM").
  String to12HourFormat() {
    try {
      // Parse the input string into a DateTime object
      DateTime parsedTime = DateFormat("HH:mm:ss").parse(this);
      
      // Format the DateTime object into 12-hour format
      return DateFormat("hh:mm a").format(parsedTime);
    } catch (e) {
      // Handle invalid format
      throw FormatException("Invalid time format. Expected 'HH:mm:ss'. Error: $e");
    }
  }
}



extension TimeDurationFormatExtension on String {
  /// Converts a 24-hour time string (e.g., "23:59:00") to a 12-hour format with AM/PM (e.g., "11:59 PM").
  String toHourFormat() {
    try {
      // Parse the input string into a DateTime object
      DateTime parsedTime = DateFormat("HH:mm").parse(this);
      
      // Format the DateTime object into 12-hour format
      return DateFormat("hh:mm a").format(parsedTime);
    } catch (e) {
      // Handle invalid format
      throw FormatException("Invalid time format. Expected 'HH:mm:ss'. Error: $e");
    }
  }
}


extension TimeRangeFormatter on String {
  String to12HourRangeHourFormat() {
    //to convert a time range like 06:00:00-06:01:00 to a 12-hour format like 4:00pm - 5:00pm
    // Split the input string to get start and end times
    List<String> times = this.split('-');
    if (times.length != 2) {
      throw ArgumentError('Invalid time range format');
    }

    // Define a DateFormat for parsing and formatting
    final DateFormat inputFormat = DateFormat("HH:mm:ss");
    final DateFormat outputFormat = DateFormat("h:mma");

    // Parse and convert start time
    final DateTime startTime = inputFormat.parse(times[0]);
    final String formattedStartTime = outputFormat.format(startTime).toLowerCase();

    // Parse and convert end time
    final DateTime endTime = inputFormat.parse(times[1]);
    final String formattedEndTime = outputFormat.format(endTime).toLowerCase();

    // Combine and return the formatted time range
    return "$formattedStartTime - $formattedEndTime";
  }
}



extension TimeRangeDashFormatter on String {
  String to12HourDashRangeHourFormat() {
    try {
      // Split the input string to get start and end times
      List<String> times = this.split('-');
      if (times.length != 2) {
        throw ArgumentError('Invalid time range format. Expected format: "HH:mm:ss-HH:mm:ss".');
      }

      // Define a DateFormat for parsing and formatting
      final DateFormat inputFormat = DateFormat("HH:mm:ss");
      final DateFormat outputFormat = DateFormat("h:mma");

      // Parse and convert start time
      final DateTime startTime = inputFormat.parse(times[0]);
      final String formattedStartTime = outputFormat.format(startTime).toLowerCase();

      // Parse and convert end time
      final DateTime endTime = inputFormat.parse(times[1]);
      final String formattedEndTime = outputFormat.format(endTime).toLowerCase();

      // Combine and return the formatted time range
      return "$formattedStartTime - $formattedEndTime";
    } catch (e) {
      throw Exception('Error formatting time range: $e');
    }
  }
}



extension DateFormatter on String {
  //timestamp like 2024-12-09T00:00:00.000000Z to a more human-readable format such as '9th December 2024'
  String toReadableDate() {
    // Parse the ISO 8601 date string
    DateTime parsedDate = DateTime.parse(this);

    // Determine the suffix for the day
    String getDaySuffix(int day) {
      if (day >= 11 && day <= 13) return 'th'; // Special case for 11th, 12th, 13th
      switch (day % 10) {
        case 1:
          return 'st';
        case 2:
          return 'nd';
        case 3:
          return 'rd';
        default:
          return 'th';
      }
    }

    // Extract day, suffix, month, and year
    int day = parsedDate.day;
    String suffix = getDaySuffix(day);
    String month = DateFormat.MMM().format(parsedDate); // Full month name
    int year = parsedDate.year;

    // Return the formatted date string
    return '$day$suffix $month $year';
  }
}


extension DateFormatterDateAndTime on String {
  String toReadableDateAndTime({bool includeSeconds = false}) {
    DateTime parsedDate = DateTime.parse(this);

    String getDaySuffix(int day) {
      if (day >= 11 && day <= 13) return 'th';
      switch (day % 10) {
        case 1: return 'st';
        case 2: return 'nd';
        case 3: return 'rd';
        default: return 'th';
      }
    }

    String formatTime(DateTime date, {bool includeSeconds = false}) {
      int hour = date.hour;
      int minute = date.minute;
      int second = date.second;
      String period = hour >= 12 ? 'PM' : 'AM';
      
      hour = hour % 12;
      hour = hour == 0 ? 12 : hour;
      
      String minuteStr = minute.toString().padLeft(2, '0');
      String secondStr = second.toString().padLeft(2, '0');
      
      return includeSeconds 
          ? '$hour:$minuteStr:$secondStr $period'
          : '$hour:$minuteStr $period';
    }

    const List<String> monthNames = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];

    return '${parsedDate.day}${getDaySuffix(parsedDate.day)} ${monthNames[parsedDate.month - 1]} ${parsedDate.year} at ${formatTime(parsedDate, includeSeconds: includeSeconds)}';
  }
}

extension DurationFormatter on String {
  String formatDuration() {
    int duration = int.tryParse(this) ?? 0;

    if (duration < 60) {
      return "$duration min";
    } else {
      int hours = duration ~/ 60; // Full hours
      int minutes = duration % 60; // Remaining minutes

      if (minutes == 0) {
        return "$hours hour${hours > 1 ? 's' : ''}";
      } else {
        return "$hours hour${hours > 1 ? 's' : ''} $minutes min";
      }
    }
  }


  String formatDurationNew() {
  int duration = int.tryParse(this) ?? 0;

  if (duration < 60) {
    return "$duration,min"; // <-- comma for splitting
  } else {
    int hours = duration ~/ 60;
    int minutes = duration % 60;

    if (minutes == 0) {
      return "$hours,hour";
    } else {
      return "$hours,hour $minutes min";
    }
  }
}

List<String> formatDurationParts() {
  int duration = int.tryParse(this) ?? 0;

  if (duration < 60) {
    return ["$duration", "min"];
  } else {
    int hours = duration ~/ 60;
    int minutes = duration % 60;

    if (minutes == 0) {
      return ["$hours", "hour"];
    } else {
      // if you want minutes to be the second part
      return ["$hours hour $minutes", "min"];
    }
  }
}

}





extension DateFormatterNew on DateTime {
  //convert Date.now() to this format "2024-12-06"
  String toFormattedDate() {
    return "${this.year}-${this.month.toString().padLeft(2, '0')}-${this.day.toString().padLeft(2, '0')}";
  }
}





 String formatDatePeriodAppointment(String dateString) {
  DateTime dateTime = DateTime.parse(dateString);
  DateTime now = DateTime.now();

  // Normalize to remove hours/minutes for accurate comparison
  DateTime today = DateTime(now.year, now.month, now.day);
  DateTime tomorrow = today.add(const Duration(days: 1));
  DateTime yesterday = today.subtract(const Duration(days: 1));

  if (dateTime.isAtSameMomentAs(today)) {
    return 'Today';
  } else if (dateTime.isAtSameMomentAs(tomorrow)) {
    return 'Tomorrow';
  } else if (dateTime.isAtSameMomentAs(yesterday)) {
    return 'Yesterday';
  } else {
    // Format as: 14th, Sunday, Sept, 2025
    final day = dateTime.day;
    final suffix = _getDaySuffix(day);
    final formatted = DateFormat('EEEE, MMM, yyyy').format(dateTime); 
    return '$day$suffix, $formatted';
  }
}

String _getDaySuffix(int day) {
  if (day >= 11 && day <= 13) return 'th';
  switch (day % 10) {
    case 1: return 'st';
    case 2: return 'nd';
    case 3: return 'rd';
    default: return 'th';
  }
}
