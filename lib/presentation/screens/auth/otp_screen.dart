import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';

import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:revbankapp/core/theme/custom_typography.dart';
import 'package:revbankapp/core/utils/constants.dart';
import 'package:revbankapp/core/utils/width_constraints.dart';
import 'package:revbankapp/presentation/screens/pages/tab.dart';
import 'package:revbankapp/presentation/widget/app_bar.dart';
import 'package:revbankapp/presentation/widget/custom_button.dart';
import 'package:revbankapp/presentation/widget/header_with_title.dart';

class UserOtpScreen extends StatefulWidget {
  const UserOtpScreen({super.key});

  @override
  State<UserOtpScreen> createState() => _UserOtpScreenState();
}

class _UserOtpScreenState extends State<UserOtpScreen> {
  TextEditingController _pinFieldController = TextEditingController();
   final _errorAnimationController =StreamController<ErrorAnimationType>.broadcast();
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _pinFieldController = TextEditingController();
    
  }

  @override
  void dispose() {
    _pinFieldController.dispose();
    _errorAnimationController.close();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       // backgroundColor: CustomTypography.kPrimaryColorOverlay,
      appBar: CustomAppBar(
        backgroundColor: CustomTypography.kWhiteColor,
        leadingColor: CustomTypography.kBlackColor,
      ),
       body: SafeArea(
        child: SizedBox(
          
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
             HeaderWithTitle(title: "Enter Code ", subtitle: "Enter the verification code sent to your email jujube@gmail.com. 😉"),
              SizedBox(height: Sizing.kHSpacing20),
              _buildOTPSection(),
             _buildAuthCodeTimerSection(),
              SizedBox(height: Sizing.kHSpacing20),

             _buildAuthWrongMailSection(),
              SizedBox(height: Sizing.kHSpacing20),

             _buildButtonSection(),
              
              // _buildPathSection(),
              // Spacer(),
              // _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOTPSection(){
    return WidthConstraint(context).withHorizontalSymmetricalPadding(
      child: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
                  Text('Enter OTP', style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                    color: CustomTypography.kBlackColor,
                    fontWeight: FontWeight.w400,
                    fontSize: Sizing.kSizingText14,)),
              SizedBox(height: Sizing.kHSpacing12),
                    _buildPinSection(),
                    
          ],
        ),
      ),
    );

  }


    Widget _buildPinSection() {
    return Container(
      width: MediaQuery.sizeOf(context).width,
      child: PinCodeTextField(
        controller: _pinFieldController,
        //autoFocus: true,
        length: 6,
        obscureText: false,
        autoDisposeControllers: false,
        blinkWhenObscuring: true,
        keyboardType: TextInputType.number,
        textStyle: Theme.of(context).textTheme.headlineLarge?.copyWith(
              fontSize: Sizing.kSizingText14,
              color: CustomTypography.kBlackColor,
              fontWeight: FontWeight.w400
            ),
        pinTheme: PinTheme(
          shape: PinCodeFieldShape.box,
          borderRadius: BorderRadius.circular(Sizing.kBorderRadius * 3),
          borderWidth: 0.2,
          fieldHeight: 50,
          inactiveBorderWidth: 1.3,
          activeBorderWidth: 1.3,
          fieldWidth: 54,
          activeFillColor: CustomTypography.kWhiteColor,
          activeColor:_hasError ? Colors.red : CustomTypography.kGreyColor,
          inactiveColor: _hasError
              ? Colors.red
              : CustomTypography.kGreyColor,
          selectedColor:_hasError ? Colors.red : CustomTypography.kGreyColor,
          selectedFillColor: CustomTypography.kWhiteColor,
          inactiveFillColor: CustomTypography.kWhiteColor,
        ),
        cursorColor: CustomTypography.kPrimaryColor,
        cursorWidth: 1,
        cursorHeight: 20.46,
        
        hintCharacter: '-',
        hintStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontSize: Sizing.kSizingText14,
              color: CustomTypography.kBlackColor,
              fontWeight: FontWeight.w400
            ),
        animationDuration: const Duration(milliseconds: 300),
        errorAnimationController: _errorAnimationController,
        enableActiveFill: true,
        appContext: context,
        errorTextSpace: 40,
        
        onChanged: (String value) {
          setState(() {
            _hasError = false;
          });
        },

        validator: (value) {
          return _pinFieldController.text.isEmpty ? "Pin is required" : null;
        },
      ),
    );
  }




   Widget _buildAuthCodeTimerSection() {
    return Container(
      width: MediaQuery.sizeOf(context).width,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text.rich(
            TextSpan(
              text: "Resend Code in ",
              children: [
                TextSpan(
                  text: ' 02:00 ',
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w400,
                    color: CustomTypography.kPrimaryColor,
                    fontSize: Sizing.kSizingText14,
                  ),
                  //recognizer: _tapRecognizerSignIn,
                ),
              ],
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.w400,
                // height: 0.15.h,
                color: CustomTypography.kBlackBill,
                fontSize: Sizing.kSizingText14,
              ),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }



   Widget _buildAuthWrongMailSection() {
    return Container(
      width: MediaQuery.sizeOf(context).width,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text.rich(
            TextSpan(
              text: "Wrong email address? ",
              children: [
                TextSpan(
                  text: ' change email ',
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w500,
                    color: CustomTypography.kPrimaryColor,
                    fontSize: Sizing.kSizingText14,
                     decoration: TextDecoration.underline,
                  ),
                  
                  //recognizer: _tapRecognizerSignIn,
                ),
              ],
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.w400,
                // height: 0.15.h,
                color: CustomTypography.kGreyColorText,
                fontSize: Sizing.kSizingText14,
              ),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }


     Widget _buildButtonSection(){
    return   WidthConstraint(context).withHorizontalSymmetricalPadding(
      child: CustomButton(
                  type: ButtonType.regularButton(
                    onTap: () {
                    //  context.router.push(const CompleteProfileRoute());
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const TabScreen()));
                    },
                    label: "Next",
                    backgroundGradient: LinearGradient(
                      colors: [Color(0xffF15F27), Color(0xffFFA684)],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    isDisabledMode: false,
                    isLoadingMode: false,
                    elevation: 0.3
                  ),
                
      ),
    );
  }

}