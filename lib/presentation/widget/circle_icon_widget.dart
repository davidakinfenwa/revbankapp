import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CircleIconWidget extends StatelessWidget {
  const CircleIconWidget({
    super.key,
    required this.svgIconPath,
    required this.size,
    this.backgroundColor = Colors.grey,
    this.iconColor,
  });

  final String svgIconPath;
  final double size;
  final Color backgroundColor;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: backgroundColor,
      ),
      child: Center(
        child: SvgPicture.asset(
          svgIconPath,
          width: size * 0.5, // Icon size is 50% of the circle for balance
          height: size * 0.5,
          colorFilter: ColorFilter.mode(iconColor ?? Colors.black, BlendMode.srcIn),
        ),
      ),
    );
  }
}