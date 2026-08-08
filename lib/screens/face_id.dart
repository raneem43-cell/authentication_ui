import 'package:flutter/material.dart';
import 'package:authentication_ui/constants/app_colors.dart';
import 'package:authentication_ui/constants/app_text_styles.dart';
import 'package:authentication_ui/widgets/custom_button.dart';

class FaceId extends StatefulWidget {
  const FaceId({super.key});

  @override
  State<FaceId> createState() => _FaceIdState();
}

class _FaceIdState extends State<FaceId> {
  @override
  Widget build(BuildContext context) {
     return Scaffold(
       backgroundColor: AppColors.background,
    body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("OTP Verification",style: AppTextStyles.heading,),
            SizedBox(height: 32,)
            ,Text("Add a PIN number to make your account \n more secure and easy to sign in.",style: AppTextStyles.text2,),
            SizedBox(height: 70,),
             Image.asset("assets/images/face.png",height: 120,width: 120,alignment: Alignment.center,),
             SizedBox(height: 500,)
             ,CustomButton(text: "Submit", onPressed: (){
              
             })








             ])));
  }
}