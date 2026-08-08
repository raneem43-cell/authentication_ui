import 'package:flutter/material.dart';
import 'package:authentication_ui/widgets/logo_app.dart';
import 'package:authentication_ui/constants/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    goToNextScreen();
  }

  Future<void> goToNextScreen() async {
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

  Navigator.pushReplacementNamed(context, "onboarding");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
        

      body:  Container(
        
      child:Column(children: [
        SizedBox(height: 150,),
       Stack(
        alignment: AlignmentGeometry.center,
  children: [
    
    Image.asset(
      "assets/images/onboarding.png",
      width: 433,
      height: 433.03,alignment: Alignment.center,
    ),

   Positioned(
  bottom: 180,
  top: 180,
  left: 73,
  right: 73,
  child: LogoApp(
    h: 72.04,
    w: 72.05,
    size: 30,
  ),
),
  ],
)])));
  }
}