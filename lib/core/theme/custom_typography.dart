
import 'package:flutter/material.dart';
import 'package:revbankapp/core/utils/color_util.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:revbankapp/core/utils/constants.dart';


// ignore: avoid_classes_with_only_static_members
class CustomTypography {

  static final kPrimaryColor = ColorUtil.colorFromHex('#F15E26');
  static final kPrimaryColorOverlay = ColorUtil.colorFromHex('#FEF7F4');
  

  //Bar chart
  

  static final kSecondaryColor = ColorUtil.colorFromHex('#04B6BF');


  //ALERT COLOR

  static final kErrorColor = ColorUtil.colorFromHex('#BF1A22');
  static final kErrorColor100 = ColorUtil.colorFromHex('#FBDDD0');
  static final kErrorColor200 = ColorUtil.colorFromHex('#F8B582');
  static final kErrorColor300 = ColorUtil.colorFromHex('#EB8171');
  static final kErrorColor400 = ColorUtil.colorFromHex('#D8514C');
  static final kErrorColor500 = ColorUtil.colorFromHex('#BF1A22');
  static final kErrorColor600 = ColorUtil.colorFromHex('#A41326');
  static final kErrorColor700 = ColorUtil.colorFromHex('#890D29');
  static final kErrorColor800 = ColorUtil.colorFromHex('#6E0828');
  
  static final kErrorColor10 = kErrorColor.withOpacity(.10);
  static final kErrorColor50 = kErrorColor.withOpacity(.50);

  static final kWarningColor = ColorUtil.colorFromHex('#FC9905');
  static final kWarningColor100 = ColorUtil.colorFromHex('#FEF2CC');
  static final kWarningColor200 = ColorUtil.colorFromHex('#FEE294');
  static final kWarningColor300 = ColorUtil.colorFromHex('#FECE68');
  static final kWarningColor400 = ColorUtil.colorFromHex('#FDBA43');
  static final kWarningColor500 = ColorUtil.colorFromHex('#FC9905');
  static final kWarningColor600 = ColorUtil.colorFromHex('#D87A03');
  static final kWarningColor700 = ColorUtil.colorFromHex('#B55F02');
  static final kWarningColor800 = ColorUtil.colorFromHex('#924601');
  static final kWarningColor900 = ColorUtil.colorFromHex('#783500');
  static final kWarningColor10 = kWarningColor.withOpacity(.10);
  static final kWarningColor50 = kWarningColor.withOpacity(.50);
  static final kTextInputColor = ColorUtil.colorFromHex('#344054');

  static final kSuccessColor = ColorUtil.colorFromHex('#0F7F41');
  static final kSuccessColor100 = ColorUtil.colorFromHex('#CCF8CE');
  static final kSuccessColor200 = ColorUtil.colorFromHex('#9CF2A9');
  static final kSuccessColor300 = ColorUtil.colorFromHex('#65D882');
  static final kSuccessColor400 = ColorUtil.colorFromHex('#3CB265');
  static final kSuccessColor500 = ColorUtil.colorFromHex('#0F7F41');
  static final kSuccessColor600 = ColorUtil.colorFromHex('#0A6D40');
  static final kSuccessColor700 = ColorUtil.colorFromHex('#075B3D');
  static final kSuccessColor800 = ColorUtil.colorFromHex('#044938');
  static final kSuccessColor900 = ColorUtil.colorFromHex('#023C34');
  static final kSuccessColor25 = ColorUtil.colorFromHex('#E5FCE1');
  static final kSuccessColor10 = kSuccessColor.withOpacity(.10);
  static final kSuccessColor50 = kSuccessColor.withOpacity(.50);

  static final kInfoColor = ColorUtil.colorFromHex('#03759B');

  static final kInfoColor900 = ColorUtil.colorFromHex('#00234A');
  static final kInfoColor10 = kInfoColor.withOpacity(.10);
  static final kInfoColor50 = ColorUtil.colorFromHex('#D6FBF7');

  // static const kGreyColor = Colors.grey;

  static final kGreyColorlabel = ColorUtil.colorFromHex('#202223');
  static final kGreyColorBorderSide = ColorUtil.colorFromHex('#B7C6CC');
  static final kGreyColorButton = ColorUtil.colorFromHex('#F4F4F4');
  static final kGreySubText = ColorUtil.colorFromHex('#64748b');

  static final kGreyColor = ColorUtil.colorFromHex('#D9D9D9');
  static final kGreyColorSoft = ColorUtil.colorFromHex('#F7f7f7');
  static final kGreyColor10 = ColorUtil.colorFromHex('#C7C7C7');
  static final kGreyColor20 = ColorUtil.colorFromHex('#939393');
  static final kGreyColor30 = ColorUtil.colorFromHex('#C6D1D8');
  static final kGreyColor40 = ColorUtil.colorFromHex('#9CA3AF');
  static final kGreyColor50 = ColorUtil.colorFromHex('#6C757D');
  static final kGreyColor60 = ColorUtil.colorFromHex('#4E5C6B');
  static final kGreyColor7F = ColorUtil.colorFromHex('#7F8088');
  static final kGreyColor70 = ColorUtil.colorFromHex('#364559');
  static final kGreyColor80 = ColorUtil.colorFromHex('#808D9E');
  static final kGreyColor90 = ColorUtil.colorFromHex('#7B7B7B');
  static final kGreyColorText = ColorUtil.colorFromHex('#928A85');
  static final kGreyColor5050 = ColorUtil.colorFromHex('#F5F9FA');
  static final kBlackNew = ColorUtil.colorFromHex('#263238');
   static final kSubAppsTextColors = ColorUtil.colorFromHex('#333333');
    static final kFreelanceBackgroundColor = ColorUtil.colorFromHex('#f6f6f6');

  //additional colors
  static const kWhiteColor = Colors.white;
  static const kWhiteColor54 = Colors.white54;
  static final kLineColor = ColorUtil.colorFromHex('#E3E7EC');
  static final kSoftBlueColor = ColorUtil.colorFromHex('#4A4A65');

  static const kBlackColor = Colors.black;
  static const kTransparentColor = Colors.transparent;
  static final kLightGreyColor = ColorUtil.colorFromHex('#E5E5E5');
  static final kBackgroundColor = ColorUtil.colorFromHex('#FFFFFF');
  static final kBlackBill = ColorUtil.colorFromHex('#1b181c');
  static final kBlackbill24 = ColorUtil.colorFromHex('#242424');
  static final kBackgroundColorBorderRipple = ColorUtil.colorFromHex('#a7a8a9');
  static final kTitleSmall = ColorUtil.colorFromHex('#979797');
  static final kTitleMedium = ColorUtil.colorFromHex('#344054');
  static final kTitleLarge = ColorUtil.colorFromHex('#344053');
  static final kTabBarColor = ColorUtil.colorFromHex('#616161');
  static final kScheduleBlackColor = ColorUtil.colorFromHex('#292D32');
  static final kGreyTextfieldFill = ColorUtil.colorFromHex('#EFEFEFC7');

  static final kTextFieldBorderColor = kLineColor;

//Tab Colrs
  static final kTabFill = ColorUtil.colorFromHex('#FFFFFF');
  static final kTabNotFill = ColorUtil.colorFromHex('#18465A');

  static const String fontNamePoppins = 'Poppins';
  // static const String fontNameOpen = 'Poppins';
  // static const String fontName2 = 'Poppins';
  //static const String fontName2 = 'MontserratAlternates';
  static TextStyle fontStyle = TextStyle(fontSize: 14.sp);

  static final ThemeData _defaultTheme = ThemeData(
    fontFamily: fontNamePoppins,
    primaryColor: kPrimaryColor,
    colorScheme: ColorScheme.fromSwatch().copyWith(secondary: kSecondaryColor),
    textSelectionTheme: TextSelectionThemeData(cursorColor: kPrimaryColor),
    visualDensity: VisualDensity.adaptivePlatformDensity,
    iconTheme: IconThemeData(size: 24.0.sp),
    inputDecorationTheme: InputDecorationTheme(
      labelStyle: fontStyle,
      hintStyle: fontStyle,
      prefixStyle: fontStyle,
      suffixStyle: fontStyle,
      contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: kTextFieldBorderColor),
        // gapPadding: Sizing.kZeroValue,
      ),
      border: OutlineInputBorder(
        borderSide: BorderSide(color: kTextFieldBorderColor),
        // gapPadding: Sizing.kZeroValue,
      ),
    ),
    scaffoldBackgroundColor: kBackgroundColor,
    appBarTheme: AppBarTheme(
      color: kBackgroundColor,
      elevation: Sizing.kZeroValue,
    ),
  );

  static final ThemeData darkThemeDataModifications = _defaultTheme.copyWith(
      scaffoldBackgroundColor: CustomTypography.kBlackColor,
      appBarTheme: const AppBarTheme(
        color: CustomTypography.kBlackColor,
        elevation: Sizing.kZeroValue,
      ),
      textTheme: TextTheme(
        displayLarge: TextStyle(
          fontFamily: fontNamePoppins,
          fontWeight: FontWeight.w700,
          fontSize: 64.sp,
        ),

        displayMedium: TextStyle(
          fontFamily: fontNamePoppins,
          fontWeight: FontWeight.w600,
          fontSize: 56.sp,
        ),

        //H3 Regular
        displaySmall: TextStyle(
          fontFamily: fontNamePoppins,
          fontWeight: FontWeight.w700,
          fontSize: 48.sp,
        ),
        //Heading
        headlineLarge: TextStyle(
          fontFamily: fontNamePoppins,
          fontWeight: FontWeight.w700,
          fontSize: 20.sp,
        ),
        headlineMedium: TextStyle(
          fontFamily: fontNamePoppins,
          fontWeight: FontWeight.w400,
          fontSize: 16.sp,
        ),

        headlineSmall: TextStyle(
          fontFamily: fontNamePoppins,
          fontWeight: FontWeight.w400,
          fontSize: 16.sp,
        ),

        titleLarge: TextStyle(
            fontFamily: fontNamePoppins,
            fontWeight: FontWeight.w500,
            fontSize: 20.sp,
            color: CustomTypography.kWhiteColor),

        titleMedium: TextStyle(
          fontFamily: fontNamePoppins,
          fontWeight: FontWeight.w700,
          fontSize: 18.sp,
        ),

        titleSmall: TextStyle(
          fontFamily: fontNamePoppins,
          fontWeight: FontWeight.w700,
          fontSize: 16.sp,
        ),

        labelLarge: TextStyle(
            fontFamily: fontNamePoppins,
            fontWeight: FontWeight.w500,
            fontSize: 14.sp,
            color: kGreyColor60),
        labelMedium: TextStyle(
          fontFamily: fontNamePoppins,
          fontWeight: FontWeight.w500,
          fontSize: 12.sp,
        ),
        labelSmall: TextStyle(
          fontFamily: fontNamePoppins,
          fontWeight: FontWeight.w400,
          fontSize: 16.sp,
        ),
      ));
  // Add more modifications for dark theme here
  // You can modify colors, text styles, etc.

  static final ThemeData themeDataModifications = _defaultTheme.copyWith(
      textTheme: TextTheme(
        bodyLarge:  TextStyle(
      fontFamily: fontNamePoppins,
      fontWeight: FontWeight.w700,
      color: kBlackNew,
      fontSize: 32.sp,
    ) ,
    bodyMedium:  TextStyle(
      fontFamily: fontNamePoppins,
      fontWeight: FontWeight.w700,
      color: kBlackNew,
      fontSize: 20.sp,
    ),
    bodySmall:  TextStyle(
      fontFamily: fontNamePoppins,
      fontWeight: FontWeight.w700,
      color: kBlackNew,
      fontSize: 16.sp,
    ),
    displayLarge: TextStyle(
      fontFamily: fontNamePoppins,
      fontWeight: FontWeight.w700,
      fontSize: 64.sp,
    ),

    displayMedium: TextStyle(
      fontFamily: fontNamePoppins,
      fontWeight: FontWeight.w600,
      fontSize: 56.sp,
    ),

    //H3 Regular
    displaySmall: TextStyle(
      fontFamily: fontNamePoppins,
      fontWeight: FontWeight.w700,
      fontSize: 48.sp,
    ),
    //Heading
    headlineLarge: TextStyle(
      fontFamily: fontNamePoppins,
      fontWeight: FontWeight.w700,
      color: kBlackNew,
      fontSize: 20.sp,
    ),
    headlineMedium: TextStyle(
      fontFamily: fontNamePoppins,
      fontWeight: FontWeight.w400,
      color: kBlackNew,
      fontSize: 16.sp,
    ),

    headlineSmall: TextStyle(
      fontFamily: fontNamePoppins,
      fontWeight: FontWeight.w400,
      color: kTabBarColor,
      fontSize: 16.sp,
    ),

    titleLarge: TextStyle(
        fontFamily: fontNamePoppins,
        fontWeight: FontWeight.w500,
        fontSize: 20.sp,
        color: kGreyColor90),

    titleMedium: TextStyle(
        fontFamily: fontNamePoppins,
        fontWeight: FontWeight.w400,
        fontSize: 16.sp,
        color: kGreyColor90),

    titleSmall: TextStyle(
        fontFamily: fontNamePoppins,
        fontWeight: FontWeight.w700,
        fontSize: 16.sp,
        color: kGreyColor90),

    labelLarge: TextStyle(
        fontFamily: fontNamePoppins,
        fontWeight: FontWeight.w500,
        fontSize: 14.sp,
        color: kGreyColor60),

    labelMedium: TextStyle(
      fontFamily: fontNamePoppins,
      fontWeight: FontWeight.w400,
      fontSize: 16.sp,
      color: kGreyColor10,
    ),
    labelSmall: TextStyle(
      fontFamily: fontNamePoppins,
      fontWeight: FontWeight.w400,
      fontSize: 16.sp,
    ),
  ));
}
