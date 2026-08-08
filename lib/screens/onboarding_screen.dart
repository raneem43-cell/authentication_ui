import 'package:authentication_ui/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:authentication_ui/widgets/logo_app.dart';
import 'package:authentication_ui/widgets/custom_button.dart';
import 'package:authentication_ui/constants/app_colors.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 60,),
            LogoApp(h: 38, w: 141, size: 20)
            ,SizedBox(height: 20,),
            Stack(
     children: [
    Image.asset(
      "assets/images/onboarding.png",
      width: 433,
      height: 433.03,
    ),

    Positioned(
      bottom: 0,
      top: -50,
      left: -250,
      right: 0,
      child: Image.asset(
      "assets/images/doctor.png", width: 433,
      height: 433.03,
     
    ),
    
      
    ),
    Positioned(
      bottom: -200,
      top: 300,
      left: 30,
      right: 30,
      child: Text("      Best Doctor\n Appointment App",style: AppTextStyles.text,),
    
      
    ),
      ],
    ),
    SizedBox(height: 40,),
    Text("Manage and schedule all of your medical appointments easily \n with Docdoc to get a new experience.",style: AppTextStyles.text3,textAlign:TextAlign.center,),
    SizedBox(height: 20,),
     CustomButton(text: "Get Started", onPressed: (){
      Navigator.pushNamed(context, "login");
     }),
     SizedBox(height: 10,),
          ],
        ),
      ),
    );
  }
}