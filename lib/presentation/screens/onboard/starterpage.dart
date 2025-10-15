
import 'package:flutter/material.dart';
import 'package:revbankapp/presentation/screens/onboard/onboarder_page.dart';



class StarterSplashScreen extends StatefulWidget {
  const StarterSplashScreen({super.key});

  @override
  State<StarterSplashScreen> createState() => _StarterSplashScreenState();
}

class _StarterSplashScreenState extends State<StarterSplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> scaleAnimation;
  late Animation<double> fadeAnimation;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );
    scaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.2,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeInOut));
    fadeAnimation = Tween<double>(begin: 0, end: 1).animate(controller);
    controller.forward().then((value) {
      logginStatus();
      },
    );

    //  controller.forward();
  }

  void logginStatus() async {

  if (!mounted) return;  
 Navigator.push(context, MaterialPageRoute(builder: (context)=>OnboardScreen()));
 
}

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
             Color(0xffFF5E62),
             Color(0xffF15B22),
             Color(0xffFF7745),
             Color(0xffFA5D4D),
            
            ],
        )),
      child: ScaleTransition(
        scale: scaleAnimation,
        child: FadeTransition(
          opacity: fadeAnimation,
          child: Center(child: 
               SizedBox(
               // width: MediaQuery.sizeOf( context).width * 0.5,
                child: Text("RevBank",style: TextStyle(color: Colors.white,fontSize: 30,fontWeight: FontWeight.bold),))
          ),
        ),
      ),
    ));
  }
}