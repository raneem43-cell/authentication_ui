import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/login_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/fill_profile_screen.dart';
import 'screens/enter_code_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/custom_home.dart';
import 'screens/face_id.dart';


void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
    home: SplashScreen(),
     routes: {
      "splash": (context) => SplashScreen(),
      "onboarding": (context) => OnboardingScreen(),
      "login": (context) => LoginScreen(),
      "signup": (context) => SignupScreen(),
      "forgot": (context) => ForgotPasswordScreen(),
      "enter":(context)=>EnterCodeScreen(),
      "fill": (context) => FillProfileScreen(),
       "home":(context) => CustomHome(),
        "face":(context) => FaceId(),
     },
    ),
  );
}