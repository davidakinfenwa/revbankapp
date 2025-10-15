
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; 

NumberFormat currency(BuildContext context) {
  Locale locale = Localizations.localeOf(context);
  var formatter = NumberFormat.simpleCurrency(locale: Platform.localeName,name: "NGN");
  return formatter;
}             