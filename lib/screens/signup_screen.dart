import 'package:authentication_ui/constants/app_colors.dart';
import 'package:authentication_ui/constants/app_text_styles.dart';
import 'package:authentication_ui/widgets/form_login.dart';
import 'package:authentication_ui/widgets/divider_text.dart';
import 'package:authentication_ui/widgets/form_creat.dart';

import 'package:authentication_ui/widgets/social_button.dart';

import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       body: SingleChildScrollView(
        child:Container(
          padding: EdgeInsets.all(10),
        child: Column(
          
          children: [
             SizedBox(height: 20,),
          Align(
          alignment: Alignment.centerLeft,
         child: Text(
             "Create Account",
            style: AppTextStyles.heading,
            ),
           ),
            SizedBox(height: 10,)
            ,Text("Sign up now and start exploring all that our \n app has to offer. We're excited to welcome\n you to our community!",style: AppTextStyles.text2,),
             SizedBox(height: 30,),
             FormCreat(),
             SizedBox(height: 20,),

              DividerText(),
              SizedBox(height: 20,),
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
        style: AppTextStyles.text3,
        recognizer: TapGestureRecognizer()
          ..onTap = () {
            Navigator.pushNamed(context, "signup");
          },
      ),
    ],
  ),
)
         
          ],
        )
        ),
    ));
  }
}