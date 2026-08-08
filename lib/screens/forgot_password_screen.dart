import 'package:flutter/material.dart';
import 'package:authentication_ui/constants/app_colors.dart';
import 'package:authentication_ui/constants/app_text_styles.dart';
import 'package:authentication_ui/widgets/custom_text_form_field.dart';
import 'package:authentication_ui/widgets/custom_button.dart';
import 'package:authentication_ui/models/user_model.dart';
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController emailorphoneController = TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child:Container(
          padding: EdgeInsets.all(10),
        child: Column(
          
          children: [
            Text("Forgot Password",style: AppTextStyles.heading,),
            SizedBox(height: 32,)
            ,Text("At our app, we take the security of your \n information seriously.",style: AppTextStyles.text2,),
             SizedBox(height: 50,),
             CustomTextFormField(
              
              controller:emailorphoneController , hintText: "Password",isphone: true,validator: (value){
             if(value==null||value.isEmpty){;

              return "Please enter your  phone";}},
              
          

             ),
             SizedBox(height: 500,),
              CustomButton(
                  text: "Reset Password",
                 onPressed: () {

                      String input = emailorphoneController.text.trim();

                      if (input.contains("@")) {

                     for (var user in users.values) {
                          if(user!.email == input){
                            Navigator.pushNamed(context, "enter");
                          }
                     }

                    } else {
                      for (var user in users.values) {
                          if(user!.phone == input){
                               Navigator.pushNamed(context, "enter");
                          }
                     }

                      }

                },
                )
             ]
             )
          )
        ));
  }
}