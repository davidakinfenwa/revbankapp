
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:revbankapp/core/theme/custom_typography.dart';
import 'package:revbankapp/core/utils/constants.dart';
import 'package:revbankapp/core/utils/width_constraints.dart';
import 'package:revbankapp/presentation/screens/auth/create_account.dart';
import 'package:revbankapp/presentation/widget/custom_button.dart';



class OnboardScreen extends StatefulWidget {
  const OnboardScreen({super.key});

  @override
  State<OnboardScreen> createState() => _OnboardScreenState();
}

class _OnboardScreenState extends State<OnboardScreen>
    with TickerProviderStateMixin {
  int _currentPage = 0;
  late PageController _pageController;
  late AnimationController _animationController;
  late Animation<Offset> _slideranimation;
  TapGestureRecognizer _tapRecognizerSignIn = TapGestureRecognizer();

  double _pageOffset = 0.0;

  final List<Color> _backgroundColors = [
    Color(0xFF1D1E25),
    Color(0xFF1D1E25),
    Color(0xFF1D1E25),
  ];

  final List<Map<String, String>> onboardData = [
    {
      "image": "assets/images/onboardimg.png",
      "title": "Welcome to RevBank",
      "description":
          "Make payment easier with RevBank.",
    },
    {
      "image": "assets/images/onboardimg.png",
      "title": "View Transactions at a glance",
      "description":
          "With RevBank, you can view your transactions at a glance. with ease.",
    },
    {
      "image": "assets/images/onboardimg.png",
      "title": "Save, invest and earn more",
      "description":
          "With RevBank, you can save, invest and earn more. with ease.",
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController()
      ..addListener(() {
        setState(() {
          _pageOffset = _pageController.page ?? 0.0;
        });
      });

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _slideranimation =
        Tween<Offset>(begin: const Offset(0.5, 0), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeInOut,
          ),
        );
    _animationController.forward();

    _tapRecognizerSignIn = TapGestureRecognizer()..onTap = _handlePressSignIn;
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  Color get backgroundColor {
    int basePage = _pageOffset.floor();
    double percent = _pageOffset - basePage;
    Color start =
        _backgroundColors[basePage.clamp(0, _backgroundColors.length - 1)];
    Color end =
        _backgroundColors[(basePage + 1).clamp(
          0,
          _backgroundColors.length - 1,
        )];
    return Color.lerp(start, end, percent) ?? start;
  }

  void _handlePressSignIn() {
    HapticFeedback.vibrate();
    //context.router.push(const SignUpPrivacyRoute());
    // context.router.replace(const CustomerSignupRoute());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomTypography.kPrimaryColorOverlay,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: MediaQuery.of(context).size.height * 0.08),
            WidthConstraint(context).withHorizontalSymmetricalPadding(
              child: Align(
                alignment: Alignment.topRight,
                child: Text(
                  "Skip",
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: CustomTypography.kPrimaryColor,
                    fontSize: Sizing.kSizingText16,
                    fontWeight: FontWeight.w500
                  ),
                ),
              ),
            ),
            Stack(
              children: [
                _buildTopImageSection(context),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    color: CustomTypography.kWhiteColor,
                    child: SizedBox(
                      height: MediaQuery.of(context).size.height * 0.43,
                      width: double.infinity,
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: onboardData.length,
                        onPageChanged: (index) {
                          setState(() => _currentPage = index);
                          _animationController.forward(from: 0);
                        },
                        itemBuilder: (context, index) => _buildPageContent(
                          context,
                          image: onboardData[index]["image"]!,
                          title: onboardData[index]["title"]!,
                          description: onboardData[index]["description"]!,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopImageSection(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      // height: MediaQuery.of(context).size.height / 2,
      child: Image.asset(
        onboardData[_currentPage]["image"]!,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget _buildPageContent(
    BuildContext context, {
    required String image,
    required String title,
    required String description,
  }) {
    return SingleChildScrollView(
      child: Container(
        width: double.infinity,
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: Sizing.kHSpacing20 + 10,
            horizontal: Sizing.kHSpacing20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [_buildDotList()],
              ),
              SizedBox(height: Sizing.kHSpacing20),
              SlideTransition(
                position: _slideranimation,
                child: Text(
                  title,
                  style: TextStyle(
                    color: CustomTypography.kBlackBill,
                    fontWeight: FontWeight.w600,
                    fontSize: Sizing.kSizingText20 + 3,
                    //fontFamily: CustomTypography.fontNamePoppins
                  ),
                ),
              ),
              SizedBox(height: Sizing.kHSpacing25),
              SlideTransition(
                position: _slideranimation,
                child: Text(
                  description,
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: CustomTypography.kGreySubText,
                    fontSize: Sizing.kSizingText16,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                    height: 1.8,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              // const Spacer(),
              SizedBox(height: Sizing.kHSpacing35),
              CustomButton(
                type: ButtonType.regularButton(
                  onTap: () {
                    if (_currentPage < onboardData.length - 1) {
                      _pageController.nextPage(
                        duration: Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    } else {
                    //  context.router.push(const SignUpStartedRoute());
                      // Navigate to next screen
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const CreateAccountScreen()));
                    }
                  },
                  label: _currentPage < onboardData.length - 1 ? "Next" : "Get Started",
                  backgroundGradient: LinearGradient(
                    colors: [Color(0xffF15F27), Color(0xffFFA684)],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              SizedBox(height: Sizing.kHSpacing20),

              _buildAuthModeSwitcherSection(),
            ],
          ),
        ),
      ),
    );
  }

  Row _buildDotList() {
    return Row(
      children: List.generate(
        onboardData.length,
        (index) => _buildDots(index: index),
      ),
    );
  }

  AnimatedContainer _buildDots({required int index}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.only(right: 5),
      padding: EdgeInsets.all(6),
      // height: 13,
      // width: _currentPage == index ? 15 : 15,
      decoration: BoxDecoration(
        // borderRadius: BorderRadius.circular(10),
        shape: BoxShape.circle,
        color: _currentPage == index
            ? CustomTypography.kPrimaryColor
            : CustomTypography.kGreyColor30,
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
              text: "Already have an account? ",
              children: [
                TextSpan(
                  text: ' Login ',
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w700,
                    color: CustomTypography.kPrimaryColor,
                    fontSize: Sizing.kSizingText16,
                  ),
                  recognizer: _tapRecognizerSignIn,
                ),
              ],
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.w400,
                // height: 0.15.h,
                color: CustomTypography.kGreyColor40,
                fontSize: Sizing.kSizingText16,
              ),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
