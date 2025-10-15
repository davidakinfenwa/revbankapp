import 'package:flutter/material.dart';
import 'package:revbankapp/core/theme/custom_typography.dart';
import 'package:revbankapp/core/utils/constants.dart';
import 'package:revbankapp/core/utils/width_constraints.dart';


class HeaderWithTitle extends StatelessWidget {
  const HeaderWithTitle({super.key, required this.title, required this.subtitle});
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return WidthConstraint(context).withHorizontalSymmetricalPadding(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              color: CustomTypography.kBlackBill,
              fontSize: Sizing.kSizingText20 + 4,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: Sizing.kHSpacing12),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              color: CustomTypography.kGreyColor80,
              fontSize: Sizing.kSizingText14,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}