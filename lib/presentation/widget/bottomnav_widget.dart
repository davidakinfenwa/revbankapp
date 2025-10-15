

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:revbankapp/core/utils/constants.dart';



class BottomNavWidget extends StatelessWidget {
  const BottomNavWidget(
      {super.key,
      this.onTap,
      required this.svg,
      required this.title,
      required this.color,
      required this.svgColor,
      this.height,
      this.width
      });
  final void Function()? onTap;
  final String svg;
  final String title;
  final Color color, svgColor;
  final double? width, height;

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: BorderRadius.all(Radius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.all(Radius.circular(10)),
        splashColor: Colors.transparent, // Set the splash color to transparent
        splashFactory: InkRipple.splashFactory, // Use the default splash factory

        child: Container(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ignore: deprecated_member_use
              SizedBox(
                  width: Sizing.kWSpacing20,
                  height: Sizing.kHSpacing20,
                child: SvgPicture.asset(
                  svg,
                 color:title.toLowerCase()=="top-up"? svgColor:null,
                  // width:width ,
                  // height: height,
                ),
              ),
              SizedBox(height: 4,),
              Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w400,
                    
                    color: color,
                    fontSize: Sizing.kSizingText12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
