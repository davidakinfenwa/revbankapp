import 'package:flutter/material.dart';
import 'package:revbankapp/core/theme/custom_typography.dart';


class DialogUtil<T> {
  final BuildContext _context;

  const DialogUtil(this._context);


  Future<T?> openDialog(
      {required Widget child, bool barrierDismissable = true}) async {
    final _result = await showDialog<T>(
      barrierDismissible: barrierDismissable,
      context: _context,
      useSafeArea: false,
      // animationStyle: AnimationStyle(
      //   curve: Curves.easeInOut,
      //   duration: const Duration(milliseconds: 400),
      // ),
      builder: (context) {
        return Dialog(
          backgroundColor: CustomTypography.kWhiteColor,
          child: child);
      },
    );

    return _result;
  }

  Future<T?> bottomModal({
    required Widget child,
    bool isDismissible = true,
    bool enableDrag = true,
  }) async {
    final _result = await showModalBottomSheet<T>(
      context: _context,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      isScrollControlled: true,
      useSafeArea: true,
     // backgroundColor: Colors.red,
  constraints: BoxConstraints(
    maxWidth: MediaQuery.of(_context).size.width, // You can increase/decrease this
  ),
      builder: (context) {
        // return child;
        return SingleChildScrollView(
          child: SafeArea(
            child: Container(
              color: Colors.white,
              width: double.infinity,
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              child: child,
            ),
          ),
        );
      },
    );

    return _result;
  }
}
