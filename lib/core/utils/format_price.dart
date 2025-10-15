import 'dart:io';

import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class Utils {
  // static formatPrice(double price) => '\$ ${price.toStringAsFixed(2)}';
  // static formatDate(DateTime date) => DateFormat.yMd().format(date);
  static CurrencyTextInputFormatter formatterCurrency = CurrencyTextInputFormatter.currency(
    locale: 'en',
    symbol: '',
    decimalDigits: 2,
    enableNegative: false,
  );
  static replaceAmount(String amount) {
    return amount.replaceAll(',', '');
  }

  static formatTime(String dateString) {
    DateTime dateTime = DateTime.parse(dateString);
    return DateFormat.jm().format(dateTime); // Use 'jm' to include AM/PM
  }

  static formatDate(String dateString) {
    var date = DateFormat.yMMMMd('en_US')
        .format(DateTime.parse(dateString.toString()));
    return date;
  }

  static nonNegativeNumberTextInputFormatter(input) {
    RegExp(r'[^\d]').hasMatch(input.toString());
  }
    static String formatAmount(String value) {
    return NumberFormat("#,##0.00").format(double.parse(value));
  }

}

class BVNInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final RegExp bvnRegExp = RegExp(r'^\d{0,11}$');
    if (bvnRegExp.hasMatch(newValue.text)) {
      return newValue;
    }
    return oldValue;
  }
}

class NonNegativeNumberTextInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    if ( RegExp(r'[^\d]').hasMatch(newValue.text)) {
      // Prevent entering 0 as the first digit or any negative values.
      return oldValue;
    }
    return newValue;
  }
}



class NigerianPhoneNumberFormatter extends TextInputFormatter {
  final RegExp _nigerianPhoneNumberRegExp = RegExp(
    r'^(?:\+234|0)?(?:70|80|81|90|91)?[0-9]{0,8}$',
  );

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    if (_nigerianPhoneNumberRegExp.hasMatch(newValue.text)) {
      return newValue;
    }
    return oldValue;
  }
}

class PhoneInputFormatterLength extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final RegExp bvnRegExp = RegExp(r'^\d{0,10}$');
    if (bvnRegExp.hasMatch(newValue.text)) {
      return newValue;
    }
    return oldValue;
  }
}


extension StringCasingExtension on String {
  String toCapitalized() => length > 0 ?'${this[0].toUpperCase()}${substring(1).toLowerCase()}':'';
  String toTitleCase() => replaceAll(RegExp(' +'), ' ').split(' ').map((str) => str.toCapitalized()).join(' ');
   String get abbreviated {
    // Split the full name by space
    List<String> nameParts = split(' ');
    // Join the first letters of each part
    return nameParts.map((part) => part[0]).join().toUpperCase();
  }
}


String formatTime(String dateString) {
    DateTime dateTime = DateTime.parse(dateString);
    return DateFormat.jm().format(dateTime); // Use 'jm' to include AM/PM
  }




  String formatDatePeriod(String dateString) {
    DateTime dateTime = DateTime.parse(dateString);
    DateTime currentDate = DateTime.now();

    if (dateTime.year == currentDate.year &&
        dateTime.month == currentDate.month &&
        dateTime.day == currentDate.day) {
      return 'Today';
    } else if (dateTime.year == currentDate.year &&
        dateTime.month == currentDate.month &&
        dateTime.day == currentDate.day - 1) {
      return 'Yesterday';
    } else if (dateTime.isAfter(currentDate.subtract(const Duration(days: 7)))) {
      // Within the past week
      int daysAgo = currentDate.difference(dateTime).inDays;
      return '$daysAgo days ago';
    } else {
      // Older than a week, format normally
      return DateFormat.yMMMMd('en_US').add_EEEE().format(dateTime);
    }
  }





String formatAmountWithDecimals(String amount) {
  final formatter = NumberFormat("#,##0.00", "en_US");
  
  // Check if amount is empty or not a valid number
  if (amount.isEmpty || double.tryParse(amount) == null) {
    return '${Platform.isIOS ? '₦' : 'N'}${formatter.format(0.00)}';
  }

  return '${Platform.isIOS ? '₦' : 'N'}${formatter.format(double.parse(amount))}';
}
