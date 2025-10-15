
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:revbankapp/core/theme/custom_typography.dart';
import 'package:revbankapp/core/utils/constants.dart';
import 'package:revbankapp/core/utils/width_constraints.dart';
import 'package:revbankapp/presentation/screens/auth/otp_screen.dart';
import 'package:revbankapp/presentation/widget/app_bar.dart';
import 'package:revbankapp/presentation/widget/custom_button.dart';
import 'package:revbankapp/presentation/widget/header_with_title.dart';
import 'package:revbankapp/presentation/widget/input_field_form.dart';



class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController _firstNameController = TextEditingController();
  TextEditingController _lastNameController = TextEditingController();
  TextEditingController _userNameController = TextEditingController();
  TextEditingController _emailAddressController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
   TapGestureRecognizer _tapRecognizerSignIn = TapGestureRecognizer();


  @override
  void initState() {
    _firstNameController = TextEditingController();
    _lastNameController = TextEditingController();
    _userNameController = TextEditingController();
    _emailAddressController = TextEditingController();
    _passwordController = TextEditingController();

     // Listen for password input changes
    _passwordController.addListener(_validatePassword);
      _tapRecognizerSignIn = TapGestureRecognizer()..onTap = _handlePressSignIn;
    super.initState();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _userNameController.dispose();
    _emailAddressController.dispose();
    _passwordController.dispose();
    super.dispose();
  }


  // Track password rules
  Map<String, bool> _passwordRules = {
    'lowercase': false,
    'uppercase': false,
    'number': false,
    'special': false,
    'minLength': false,
  };

  void _validatePassword() {
    final password = _passwordController.text;

    setState(() {
      _passwordRules = {
        'lowercase': RegExp(r'[a-z]').hasMatch(password),
        'uppercase': RegExp(r'[A-Z]').hasMatch(password),
        'number': RegExp(r'\d').hasMatch(password),
        'special': RegExp(r'[!@#\$%^&*(),.?":{}|<>]').hasMatch(password),
        'minLength': password.length >= 6,
      };
    });
  }


  void _handlePressSignIn() {
    HapticFeedback.vibrate();
    //context.router.push(const SignUpPrivacyRoute());
    // context.router.replace(const CustomerSignupRoute());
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
            children: [
             HeaderWithTitle(title: "Create an account ", subtitle: "We will love to have you onboard. Enter the details below to get started 😉"),
              SizedBox(height: Sizing.kHSpacing20),
              _buildFormSection(),
              
              // _buildPathSection(),
              // Spacer(),
              // _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildFormSection() {
    return WidthConstraint(context).withHorizontalSymmetricalPadding(
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: (Sizing.kSizingMultiple)),
            Row(
              spacing: Sizing.kWSpacing10,
              children: [
                Flexible(
                  child: FormFieldInput(
                    hint: "First name",
                    controller: _firstNameController,
                    textInputType: TextInputType.name,
                   
                  ),
                ),
                Flexible(
                  child: FormFieldInput(
                    hint: "Last name",
                    controller: _lastNameController,
                    textInputType: TextInputType.name,
                   
                  ),
                ),
              ],
            ),
              SizedBox(height: (Sizing.kHSpacing12+3)),

            FormFieldInput(
              hint: "Username",
              controller: _userNameController,
              textInputType: TextInputType.text,
             
            ),
             SizedBox(height: (Sizing.kHSpacing12+3)),
            FormFieldInput(
              hint: "Email address",
              controller: _emailAddressController,
              textInputType: TextInputType.emailAddress,
             
            ),
            SizedBox(height: (Sizing.kHSpacing12+3)),
            FormFieldInput(
              hint: "Create password",
              controller: _passwordController,
              textInputType: TextInputType.visiblePassword,
              obSecure: true,
             
            ),

            SizedBox(height: (Sizing.kHSpacing10)),
            _buildPasswordValidation(),
            SizedBox(height: (Sizing.kHSpacing40)),

            _buildButtonSection(),
            SizedBox(height: (Sizing.kHSpacing12+3)),

            _buildDividerSection(),

             SizedBox(height: (Sizing.kHSpacing30)),
            _buildAuthModeSwitcherSection(),
          SizedBox(height: (Sizing.kHSpacing30)),
            _buildAuthPolicySection(),
      
            // _buildGenderSection(),
          ],
        ),
      ),
    );
  }

  Row _buildDividerSection() {
    return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Flexible(
                      child: Divider(color: CustomTypography.kGreyColor),
                    ),
                    SizedBox(width: Sizing.kWSpacing20),
                     Text(
                            "or continue with",
                            style: Theme.of(context).textTheme.titleMedium!
                                .copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: CustomTypography.kGreyColor40,
                                  fontSize: Sizing.kSizingText14,
                                ),
                          )
                         ,
                    SizedBox(width: Sizing.kWSpacing20),
                    Flexible(
                      child: Divider(color: CustomTypography.kGreyColor),
                    ),
                  ],
                );
  }




  Widget _buildPasswordValidation() {
    final ruleStyle = Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: Sizing.kSizingText10,);

    Widget ruleItem(String text, bool isValid) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            isValid ? "assets/svgs/tickcircle.svg" : "assets/svgs/untickcircle.svg",
           // size: 18,
            color: isValid ? Colors.black : Colors.grey,
          ),
          SizedBox(width: 6),
          Text(
            text,
            style: ruleStyle.copyWith(
              color: isValid ? Colors.black : Colors.grey,
              fontWeight: isValid ? FontWeight.w400 : FontWeight.w400,
              fontSize: Sizing.kSizingText12,
            ),
          ),
        ],
      );
    }

    return  Container(
     width: MediaQuery.sizeOf(context).width * 0.9, // wider width for better wrapping
  child: Wrap(
   direction: Axis.horizontal,
   alignment: WrapAlignment.start, 
    runSpacing: 8,
    spacing: Sizing.kWSpacing12,
    children: [
      ruleItem("lowercase case", _passwordRules['lowercase']!),
      ruleItem("uppercase case", _passwordRules['uppercase']!),
      ruleItem("number", _passwordRules['number']!),
      ruleItem("special character", _passwordRules['special']!),
      ruleItem("6 characters", _passwordRules['minLength']!)
    
    ],
  ),
 
      
    );
  }


   Widget _buildButtonSection(){
    return   CustomButton(
                type: ButtonType.regularButton(
                  onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const UserOtpScreen()));
                  },
                  label: "Continue",
                  backgroundGradient: LinearGradient(
                    colors: [Color(0xffF15F27), Color(0xffFFA684)],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
              
    );
  }

   Widget _buildAuthModeSwitcherSection() {
    return Container(
      width: MediaQuery.sizeOf(context).width,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text.rich(
            TextSpan(
              text: "Already have  account? ",
              children: [
                TextSpan(
                  text: ' Login ',
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w400,
                    color: CustomTypography.kPrimaryColor,
                    fontSize: Sizing.kSizingText14,
                  ),
                  recognizer: _tapRecognizerSignIn,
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



   Widget _buildAuthPolicySection() {
    return Container(
      width: MediaQuery.sizeOf(context).width,
      child: Column(
        // mainAxisAlignment: MainAxisAlignment.center,
        // crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text.rich(
            TextSpan(
              text: "By continuing, you agree to our? ",
              children: [
                TextSpan(
                  text: ' Terms & Conditions ',
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w400,
                    color: CustomTypography.kBlackColor,
                    fontSize: Sizing.kSizingText14,
                  ),
                  recognizer: _tapRecognizerSignIn,
                ),
                 TextSpan(
                  text: ' and ',
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w400,
                    color: CustomTypography.kBlackColor,
                    fontSize: Sizing.kSizingText14,
                  ),
                  recognizer: _tapRecognizerSignIn,
                ),
                 TextSpan(
                  text: ' privacy policy ',
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w400,
                    color: CustomTypography.kBlackColor,
                    fontSize: Sizing.kSizingText14,
                  ),
                  recognizer: _tapRecognizerSignIn,
                ),
              ],
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.w400,
                // height: 0.15.h,
                color: CustomTypography.kGreyColor20,
                fontSize: Sizing.kSizingText14,
              ),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}