import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:revbankapp/core/theme/custom_typography.dart';
import 'package:revbankapp/core/utils/constants.dart';
import 'package:revbankapp/core/utils/width_constraints.dart';
import 'package:revbankapp/presentation/widget/app_bar.dart';
import 'package:revbankapp/presentation/widget/circle_icon_widget.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomTypography.kGreyColorSoft,
      appBar: CustomAppBar(
        backgroundColor: CustomTypography.kPrimaryColor,
        leadingColor: CustomTypography.kBlackColor,
        showLeading: false,
        title: "Profile",
        centerTitle: true,
      ),
      body: Column(
        children: [
          SizedBox(height: 20),
          _buildAppBarSection(context),
          // _buildProfileBigHeader(context),
          SizedBox(height: 20),
          _buildProfileBody(context),
        ],
      ),
      );

  }


   Widget _buildAppBarSection(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width,
      //color: CustomTypography.kBlackBill,
      child: WidthConstraint(context).withHorizontalSymmetricalPaddingBoth(
        child: SafeArea(child: _buildProfileCard(context)),
      ),
    );
  }

    Widget _buildProfileCard(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            // context.router.push(MyAccountRoute());
          },
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: Sizing.kWSpacing12,
              vertical: Sizing.kHSpacing12,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: Text("David Akinfenwa"),
          ),
        ),
      ],
    );
  }



  Widget _buildProfileListTitle(
    BuildContext context, {
    required String icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent, // keeps background transparent
      child: ListTile(
        minVerticalPadding: 0,
        contentPadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 2),
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),

        leading: CircleIconWidget(
          svgIconPath: "assets/svgs/$icon.svg",
          size: 40,
          backgroundColor: Colors.grey.shade100,
        ),
        title: Text(
          title,
          style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 16),
        ),
        trailing: SvgPicture.asset('assets/svgs/arrowforward.svg'),
      ),
    );
  }


   Widget _buildProfileBody(BuildContext context) {
    
    return Expanded(
      child: WidthConstraint(context).withHorizontalSymmetricalPadding(
        child: SingleChildScrollView(
          child:  Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildProfileListTitle(
                      context,
                      icon: "account",
                      title: "My Account",
                      onTap: () {
                        // context.router.push(MyAccountRoute());
                      },
                    ),
                    _buildProfileListTitle(
                      context,
                      icon: "refnearn",
                      title: "Refer and Earn",
                      onTap: () {
                        // context.router.push(ReferralProgramRoute());
                      },
                    ),
                    _buildProfileListTitle(
                      context,
                      icon: "map-pin",
                      title: "About Us",
                      onTap: () {
                        // context.router.push(AboutUsRoute());
                      },
                    ),

                    _buildProfileListTitle(
                      context,
                      icon: "phone",
                      title: "Contact",
                      onTap: () {
                       // context.router.push(ContactUsRoute());
                      },
                    ),
                    _buildProfileListTitle(
                      context,
                      icon: "help-circle",
                      title: "Help Center",
                      onTap: () {
                       // context.router.push(HelpCenterRoute());
                      },
                    ),
                  
                    _buildProfileListTitle(
                      context,
                      icon: "settings",
                      title: "Settings",
                      onTap: () {
                       // context.router.push(SettingsRoute());
                      },
                    ),
                  
                    // _buildLogout(
                    //   onTap: () {
                    //     showLogoutBottomSheet(context);
                    //   },
                    // ),
                    SizedBox(height: 10),
                  ],
                ),
        ),
      ),
    );
  }
}