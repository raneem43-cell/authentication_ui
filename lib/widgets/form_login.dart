import 'package:authentication_ui/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:authentication_ui/widgets/custom_text_form_field.dart';
import 'package:authentication_ui/widgets/check.dart';
import 'package:authentication_ui/screens/forgot_password_screen.dart';
import 'package:authentication_ui/constants/app_colors.dart';
import 'package:authentication_ui/models/user_model.dart';
import 'package:authentication_ui/widgets/custom_button.dart';
class FormLogin extends StatefulWidget {
  const FormLogin({super.key});

  @override
  State<FormLogin> createState() => _FormLoginState();
}

class _FormLoginState extends State<FormLogin> {
  final _formkey=GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController  yournumController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formkey,
      child: Column(
      
      children: [
         CustomTextFormField(controller:emailController ,hintText: "Email",validator: (value){
          if(value==null||value.isEmpty){
          return "Please enter your email";
          }
         return null;
         },),
         SizedBox(height: 32,),
         CustomTextFormField(controller: passwordController, hintText: "Password",obscureText: true,validator: (value){
          if(value==null||value.isEmpty){
          return "Please enter your  password";
          }
         return null;
         },  ),
         SizedBox(height: 32,),
          CustomButton(
          text: "Login",
            onPressed: () {
              if (_formkey.currentState!.validate()) {


          for (var entry in users.entries) {
         if (entry.value!.email == emailController.text &&
             entry.value!.password == passwordController.text) {
             Navigator.pushNamed(context, "home");
             return;
          }
          }
          return;
          }
          }
          
          )
           
      ]));
      }
      
      }
    