import 'package:authentication_ui/constants/app_text_styles.dart';
import 'package:authentication_ui/widgets/form_login.dart';
import 'package:authentication_ui/widgets/divider_text.dart';
import 'package:authentication_ui/constants/app_colors.dart';
import 'package:authentication_ui/widgets/social_button.dart';

import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child:Container(
          padding: EdgeInsets.all(10),
        child: Column(
          //crossAxisAlignment: CrossAxisAlignment.start,
         
          children: [
            SizedBox(height: 20,),
          Align(
          alignment: Alignment.centerLeft,
         child: Text(
             "Welcome Back",
            style: AppTextStyles.heading,
            ),
           ),
            SizedBox(height: 32,)
            ,Text("We're excited to have you back, can't wait to \n see what you've been up to since you last \n logged in.",style: AppTextStyles.text2,),
             SizedBox(height: 50,),
             FormLogin(),
             SizedBox(height: 30,),
              DividerText(),
              SizedBox(height: 45,),
              SocialButton(),
              SizedBox(height: 45,),
              RichText(

               textAlign: TextAlign.center,

               text: TextSpan(

             style:AppTextStyles.text3,
  
            children: [

            const TextSpan(

             text: "By logging, you agree to our ",

            ),

              const TextSpan(

             text: "Terms & Conditions",

             style:AppTextStyles.text4,
  

           ),

           const TextSpan(

             text: " and ",

           ),

         const TextSpan(

          text: "\nPrivacy Policy.",

        style:AppTextStyles.text4,
      ),

    ],

  ),

),
        RichText(
  text: TextSpan(
    style: AppTextStyles.text4,
    children: [
      const TextSpan(
        text: "Already have an account yet? ",
      ),
      TextSpan(
        text: "Sign Up",
        style: AppTextStyles.text5,
        recognizer: TapGestureRecognizer()
          ..onTap = () {
            Navigator.pushNamed(context, "signup");
          },
      ),
    ],
  ),
)
         
          ],
        ))
        ),
    );
  }
}