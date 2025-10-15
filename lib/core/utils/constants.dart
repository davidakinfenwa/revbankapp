
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class AppScrollPhysics {
  static const bouncingScrollPhysics = BouncingScrollPhysics();
}

printData(identifier, data) {
  return print('===> $identifier <=== $data');
}

class TimeDuration {
  static const kAnimationDuration = 300; //milliseconds
  static const kAnimationCurve = Curves.easeOut;
  static const kSnackbarDuration = 6;
  static const kOTPExpiryDuration = 180; // seconds
}

class Sizing {
  static const kAppBarHeight = 56.0;
  static const kSizingMultiple = 8.0;
  static const kSizingText14 = 14.0;
  static const kSizingText12 = 12.0;
  static const kSizingText10 = 10.0;
  static const kSizingText16 = 16.0;
  static const kSizingText18 = 18.0;
  static const kSizingText20 = 20.0;
  static const kZeroValue = 0.0;
  static const kAmountFractionDigits = 2;
  static final kStepperLineWidth = 3.0.h;
  static const kTopBarMargin = kSizingMultiple * 4.0;
  static const kLogoDiameter = 150.0;
  static const kBorderRadius = 6.0;
  static const kAvatarRadius = kSizingMultiple * 3.5;
  static const kAvatarRadiusBig = kSizingMultiple * 6.25;
  static const kLocalPhoneNumberMaxLength = 10;
  static const kPasswordMinLength = 6;
  static const kMinBadgePadding = 3.0;
  static const kMaxBadgePadding = 5.0;
  static const kProgressIndicatorStrokeWidth = 2.0;
  static const kProgressIndicatorSizeSmall = 20.0;
  static const kProgressIndicatorSizeMini = 10.0;

  // buttons & cards
  static final kButtonHeight = 38.0.h;
  static const kButtonBorderWidth = 1.0;
  static const kButtonElevation = 2.0;
  static const kCardElevation = 1.0;

  // top verification code
  static const kOTPCodeLength = 4;
  static const kOTPExpiryDuration = 30; // seconds

  // splash screen
  static const kSplashScreenDelay = 5; // seconds

  // icon images
  static final kIconImagesHeightSize = (Sizing.kSizingMultiple * 3.75).h;

  // horizontal spacing
  static final kWSpacing4 = 4.0;
  static final kWSpacing8 = 8.0;
  static final kWSpacing10 = 10.0;
  static final kWSpacing12 = 12.0;
  static final kWSpacing20 = 20.0;
  static final kWSpacing25 = 25.0;
  static final kWSpacing30 = 30.0;
  static final kWSpacing35 = 35.0;
  static final kWSpacing40 = 40.0;
  static final kWSpacing50 = 50.0;
  static final kWSpacing56 = 56.0;

  // vertical spacing
  static final kHSpacing4 = 4.0;
  static final kHSpacing8 = 8.0;
  static final kHSpacing10 = 10.0;
  static final kHSpacing12 = 12.0;
  static final kHSpacing20 = 20.0;
  static final kHSpacing25 = 25.0;
  static final kHSpacing30 = 30.0;
  static final kHSpacing35 = 35.0;
  static final kHSpacing40 = 40.0;
  static final kHSpacing50 = 50.0;
  static final kHSpacing56 = 56.0;
}

class Persistence {
  static const AUTH_KEY = 'AUTH_KEY';
  static const SENDER_ID = 'SENDER_ID';
  static const MESSAGE_INFO = 'MESSAGE_INFO';
  static const ACCOUNT_BALANCE = 'ACCOUNT_BALANCE';
  static const ACCOUNT_METRICS = 'ACCOUNT_METRICS';
  static const AUTH_USER_INFO = 'AUTH_USER_INFO';
  static const AUTH_USER_PROFILE = 'AUTH_USER_PROFILE';
  static const CONTACT_GROUPS = 'CONTACT_GROUPS';
   static const USER_CACHE = 'USER_CACHE';
}

class ClientRequestTimeout {
  /// connection timeout
  static const kConnectionTimeout = 30000;
  static const kRecieveTimeout = 30000;
}



String formatError(dynamic message) {
  if (message is Map) {
    return message.entries.toList().asMap().entries.map((entry) {
      int index = entry.key + 1;
      String key = entry.value.key;
      String values = entry.value.value.join(", ");
      return ".$values";
    }).join("\n");
  } else if (message is String) {
    return message;
  } else {
    return "Invalid input type";
  }
}



