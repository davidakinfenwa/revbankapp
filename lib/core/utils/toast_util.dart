import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ToastUtil {
  static Future<bool?> showToast(String message, {bool longLength = false, ToastGravity gravity = ToastGravity.BOTTOM, Color? backgroundColor, Color? textColor}) {
    return Fluttertoast.showToast(
      msg: message,
      toastLength: longLength ? Toast.LENGTH_LONG : Toast.LENGTH_SHORT,
      gravity: gravity,
      backgroundColor:backgroundColor ?? Colors.black,
      textColor:textColor ?? Colors.white,
      fontSize: 16.0.sp,
    );
  }
}
