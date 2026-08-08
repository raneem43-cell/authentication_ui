import 'package:authentication_ui/widgets/custom_code.dart';
import 'package:flutter/material.dart';
import 'package:authentication_ui/constants/app_colors.dart';
import 'package:authentication_ui/constants/app_text_styles.dart';
import 'package:authentication_ui/widgets/custom_button.dart';
import 'package:authentication_ui/screens/face_id.dart';
class EnterCodeScreen extends StatefulWidget {
  const EnterCodeScreen({super.key});

  @override
  State<EnterCodeScreen> createState() => _EnterCodeScreenState();
}

class _EnterCodeScreenState extends State<EnterCodeScreen> {
  @override
  Widget build(BuildContext context) {
     return Scaffold(
       backgroundColor: AppColors.background,
    
      body: SingleChildScrollView(
        child:Container(
          padding: EdgeInsets.all(10),
        child: Column(
          
          children: [
            SizedBox(height: 20,),
          Align(
          alignment: Alignment.centerLeft,
         child: Text(
             "OTP Verification",
            style: AppTextStyles.heading,
            ),
           ),
            SizedBox(height: 32,)
            ,Text("Add a PIN number to make your account \n more secure and easy to sign in.",style: AppTextStyles.text2,),
            SizedBox(height: 50,),
            CustomCode(),
             SizedBox(height: 350,)
             ,CustomButton(text: "Submit", onPressed: (){
                 Navigator.pushNamed(context, "face");
             return;
             })








             ]))));
  }
}