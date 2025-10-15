
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:revbankapp/core/theme/custom_typography.dart';
import 'package:revbankapp/core/utils/constants.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerBox extends StatelessWidget {
  final double height;
  final double width;
  final BorderRadius? borderRadius;

  const ShimmerBox({
    super.key,
    required this.height,
    required this.width,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: borderRadius ?? BorderRadius.circular(8),
      ),
    );
  }
}

class ContentPlaceholder extends StatelessWidget {
  const ContentPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: CustomTypography.kGreyColor7F!,
      direction: ShimmerDirection.ltr, // shimmer moves left → right
      period: const Duration(seconds: 2),
      child: Column(
        children: [
          /// Header row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Welcome back",
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: const Color(0xff7F8088),
                          fontSize: Sizing.kSizingText14,
                          fontWeight: FontWeight.w400,
                        ),
                  ),
                  ShimmerBox(
                    height: 16,
                    width: MediaQuery.sizeOf(context).width * 0.25,
                  ),
                ],
              ),
              SvgPicture.asset("assets/svgs/notification.svg"),
            ],
          ),

          SizedBox(height: Sizing.kHSpacing35),

          /// Wallet balance row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              /// Left side
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Wallet balance",
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: const Color(0xff7F8088),
                          fontSize: Sizing.kSizingText14,
                          fontWeight: FontWeight.w400,
                        ),
                  ),
                  ShimmerBox(
                    height: 16,
                    width: MediaQuery.sizeOf(context).width * 0.25,
                  ),
                ],
              ),

              /// Right side
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: Sizing.kWSpacing12 + 3,
                        height: Sizing.kHSpacing12 + 3,
                        child: Image.asset("assets/images/coin.png"),
                      ),
                      SizedBox(width: Sizing.kWSpacing10),
                      ShimmerBox(
                        height: 16,
                        width: MediaQuery.sizeOf(context).width * 0.25,
                      ),
                    ],
                  ),
                  Text(
                    "Tap to Redeem",
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: Colors.white,
                          fontSize: Sizing.kSizingText12,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}




class ProfileContentPlaceholder extends StatelessWidget {
  const ProfileContentPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: CustomTypography.kGreyColor7F!,
      direction: ShimmerDirection.ltr, // shimmer moves left → right
      period: const Duration(seconds: 2),
      child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                 ShimmerBox(
                  borderRadius: BorderRadius.circular(50),
                    height: MediaQuery.sizeOf(context).height * 0.09,
                    width: MediaQuery.sizeOf(context).width * 0.2,
                  ),
                SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ShimmerBox(
                    height: 12,
                    width: MediaQuery.sizeOf(context).width * 0.4,
                  ),
                    SizedBox(height: 5),
                    ShimmerBox(
                    height: 14,
                    width: MediaQuery.sizeOf(context).width * 0.3,
                  ),
                    SizedBox(height: 5),
                     ShimmerBox(
                    height: 14,
                    width: MediaQuery.sizeOf(context).width * 0.25,
                  ),
                  ],
                ),
              ],
            ),
    );
  }
}




class IconTitleActionPlaceholder extends StatelessWidget {
  const IconTitleActionPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: CustomTypography.kGreyColor7F!,
      direction: ShimmerDirection.ltr, // shimmer moves left → right
      period: const Duration(seconds: 2),
      child:Column(
        children: List.generate(5, 
        growable: true,
        (index){
          return Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: Row(
            children: [
               ShimmerBox(
                  borderRadius: BorderRadius.circular(50),
                    height: MediaQuery.sizeOf(context).height * 0.07,
                    width: MediaQuery.sizeOf(context).width * 0.15,
                  ),
              SizedBox(width: 20),
              ShimmerBox(
                    height: 12,
                    width: MediaQuery.sizeOf(context).width * 0.5,
                  ),
              Spacer(),
              ShimmerBox(
                  borderRadius: BorderRadius.circular(50),
                    height: MediaQuery.sizeOf(context).height * 0.04,
                    width: MediaQuery.sizeOf(context).width * 0.1,
                  ),
                    ],
                  ),
    );
        }),
      )
    );
  }
}