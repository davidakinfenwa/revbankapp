
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:revbankapp/core/theme/custom_typography.dart';
import 'package:revbankapp/core/utils/constants.dart';
import 'package:revbankapp/presentation/screens/pages/tabscreen_provider.dart';

import 'bottomnav_widget.dart';

class TabBottomNav extends StatelessWidget {
  const TabBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TabScreenNotifier>(
      builder: ((context, value, child) {
        return SafeArea(
          child: BottomAppBar(
            elevation: 0,
            shadowColor: Colors.black,
            padding: EdgeInsets.symmetric(
              horizontal: Sizing.kSizingMultiple * 2,
              vertical: Sizing.kSizingMultiple,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                BottomNavWidget(
                  onTap: () {
                    value.cpageIndex = 0;
                  },
                  title: "Home",
                  svg: value.cpageIndex == 0
                      ? "assets/svgs/tabs/homefill.svg"
                      : "assets/svgs/tabs/homeunfill.svg",
                  color: value.cpageIndex == 0
                      ? CustomTypography.kPrimaryColor
                      : CustomTypography.kGreyColor40,
                  svgColor: value.cpageIndex == 0
                      ? CustomTypography.kPrimaryColor
                      : CustomTypography.kGreyColor40,
                ),


                BottomNavWidget(
                  onTap: () {
                    value.cpageIndex = 1;
                  },
                  // height: 24,
                  // width: 24,
                  title: "History",
                  svg: value.cpageIndex == 1
                      ? "assets/svgs/tabs/historyfill.svg"
                      : "assets/svgs/tabs/historyunfill.svg",
                  color: value.cpageIndex == 1
                      ? CustomTypography.kPrimaryColor
                      : CustomTypography.kGreyColor40,
                  svgColor: value.cpageIndex == 1
                      ? CustomTypography.kPrimaryColor
                      : CustomTypography.kGreyColor40,
                ),

                BottomNavWidget(
                  onTap: () {
                    value.cpageIndex = 2;
                  },
                  title: "Profile",
                  svg: value.cpageIndex == 2
                      ? "assets/svgs/tabs/profilefill.svg"
                      : "assets/svgs/tabs/profileunfill.svg",
                  color: value.cpageIndex == 2
                      ? CustomTypography.kPrimaryColor
                      : CustomTypography.kGreyColor40,
                  svgColor: value.cpageIndex == 2
                      ? CustomTypography.kPrimaryColor
                      : CustomTypography.kGreyColor40,
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
