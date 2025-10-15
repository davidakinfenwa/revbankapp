
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:another_flushbar/flushbar.dart';
import 'package:revbankapp/core/utils/constants.dart';


import 'width_constraints.dart';









class FlushBarUtil {
  /// Close any currently visible flushbar
  static void flushBarClose(BuildContext context) => Flushbar().dismiss(context);

  /// Reusable error flushbar with custom message and action
  static void flushBarError<T>(
    BuildContext context, {
    required String title,
    required T message,
    Duration? duration,
    Color? backgroundColor,
    IconData? icon,
    Function()? onRefreshCallback,
    bool showAction = false,
  }) {
    final _textStyle = Theme.of(context).textTheme.bodyLarge!.copyWith(color: Colors.white, fontSize:Sizing.kSizingText16);

    final _flushbar = Flushbar(
      title: title,
      titleColor: Colors.white,
      message: message.toString(),
      messageText: Text(
        message.toString(),
        style: _textStyle,
      ),
      duration: duration ?? const Duration(seconds: 3),
      backgroundColor: backgroundColor ?? Colors.redAccent,
      icon: Icon(
        icon ?? Icons.error_outline,
        color: Colors.white,
      ),
      mainButton: !showAction
          ? null
          : TextButton(
              onPressed: onRefreshCallback ?? () {},
              child: const Text(
                'Retry',
                style: TextStyle(color: Colors.white),
              ),
            ),
    );

    _flushbar.show(context);
  }
}


void showTopSnackBar(BuildContext context, String message,  {Duration duration = const Duration(seconds: 5), Color backgroundColor = Colors.red,
  Color textColor = Colors.white,}) {
  final overlay = Overlay.of(context);
  final entry = OverlayEntry(
    builder: (context) => _TopSnackBar(message: message, backgroundColor: backgroundColor, textColor: textColor,),
  );

  overlay.insert(entry);

  Future.delayed(duration, () {
    entry.remove();
  });
}


class _TopSnackBar extends StatefulWidget {
  final String message;
  final Color backgroundColor;
  final Color textColor;

  const _TopSnackBar({
    required this.message,
    this.backgroundColor = Colors.red,
    this.textColor = Colors.white,
  });


  @override
  State<_TopSnackBar> createState() => _TopSnackBarState();
}

class _TopSnackBarState extends State<_TopSnackBar> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    _offsetAnimation = Tween<Offset>(
      begin: const Offset(0, -1.0), // Start above the screen
      end: Offset.zero,             // Slide to top
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 16,
      left: 16,
      right: 16,
      child: SlideTransition(
        position: _offsetAnimation,
        child: Material(
          elevation: 10,
          borderRadius: BorderRadius.circular(8),
          color: widget.backgroundColor,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Text(
              widget.message,
              style:  TextStyle(color: widget.textColor,fontSize: 14),
            ),
          ),
        ),
      ),
    );
  }
}
