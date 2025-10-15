
import 'package:flutter/material.dart';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:revbankapp/core/theme/custom_typography.dart';
import 'package:revbankapp/core/utils/constants.dart';

class AppBarSection extends StatefulWidget {
  const AppBarSection({super.key});

  @override
  State<AppBarSection> createState() => _AppBarSectionState();
}

class _AppBarSectionState extends State<AppBarSection> {
    bool myAnimation = false;
    double width = 0;




  @override
  Widget build(BuildContext context) {
    return _appBarContent();
  }

  Widget _appBarContent() {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
          children: [
               Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                              Text(
                                "Welcome back",
                                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                                      color: CustomTypography.kWhiteColor,
                                      fontSize: Sizing.kSizingText14,
                                      fontWeight: FontWeight.w400,
                                    ),
                              ),
                              Text(
                                "David Akinfenwa",
                                style: Theme.of(context).textTheme.bodyLarge!
                                    .copyWith(
                                      color: Colors.white,
                                      fontSize: Sizing.kSizingText16,
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                            ],
                          ),
                          SvgPicture.asset("assets/svgs/notification.svg"),
                        ],
                      ),
                      SizedBox(height: Sizing.kHSpacing35 ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "RevBank Wallet",
                                style: Theme.of(context).textTheme.bodyLarge!
                                    .copyWith(
                                      color: CustomTypography.kWhiteColor,
                                      fontSize: Sizing.kSizingText12,
                                      fontWeight: FontWeight.w400,
                                    ),
                              ),

                              Text(
                               
                                 "₦895.500,00",
                                style: Theme.of(context).textTheme.bodyLarge!
                                    .copyWith(
                                      color: Colors.white,
                                      fontSize: Sizing.kSizingText20,
                                      fontWeight: FontWeight.w700,
                                          //  fontFamily: CustomTypography.fontName2
                                    ),
                              ),

                             SizedBox(height: Sizing.kHSpacing4,),
                              InkWell(
                                onTap: () {
                                  // context.read<TabScreenNotifier>().cpageIndex=1;
                                  // context.router.replaceAll([const TabRoute()]);
                                },
                                child: Container(
                                 // width: MediaQuery.sizeOf( context).width*0.3,
                                  padding: EdgeInsets.symmetric(horizontal: Sizing.kWSpacing12,vertical: Sizing.kHSpacing8),
                                  decoration:  BoxDecoration(
                                    color: Colors.white,
                                    // borderRadius: BorderRadius.circular(5)
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    spacing: Sizing.kSizingMultiple,
                                    children: [
                                      
                                      Text(
                                        "Fund Wallet",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyLarge!
                                            .copyWith(
                                              color: Colors.black,
                                              fontSize: Sizing.kSizingText12,
                                              fontWeight: FontWeight.w600,
                                              //fontFamily: CustomTypography.fontName2
                                            ),
                                      ),
                                      SvgPicture.asset("assets/svgs/addfund.svg"),
                                    ],
                                  ),
                                ),
                              )
                             
                            ],
                          ),
                          GestureDetector(
                            onTap: () {
                              // context.router.push(const TapToRedeemRoute());
                            },
                            child: Row(
                              children: [

                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                     Text(
                                      "Interest balance",
                                      style: Theme.of(context).textTheme.bodyLarge!
                                          .copyWith(
                                             color: CustomTypography.kWhiteColor,
                                            fontSize: Sizing.kSizingText12,
                                            fontWeight: FontWeight.w400,
                                          ),
                                    ),
                                    Row(
                                      children: [
                                      SizedBox(
                                      width: Sizing.kWSpacing20,
                                      height: Sizing.kHSpacing20,
                                      child: Image.asset("assets/images/coin.png",fit: BoxFit.contain,)),
                                   SizedBox(width: Sizing.kWSpacing4),
                                        Text(
                                         
                                          "₦5,500.00",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyLarge!
                                              .copyWith(
                                                color: Colors.white,
                                                fontSize: Sizing.kSizingText20,
                                                fontWeight: FontWeight.w700,
                                               
                                              ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      "Tap to withdraw",
                                      style: Theme.of(context).textTheme.bodyLarge!
                                          .copyWith(
                                            color: Colors.white,
                                            fontSize: Sizing.kSizingText10,
                                            fontWeight: FontWeight.w700,
                                          ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                     
                    ],
                  );
  }



}