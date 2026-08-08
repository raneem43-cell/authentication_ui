import 'package:authentication_ui/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:authentication_ui/widgets/custom_text_form_field.dart';
import 'package:authentication_ui/widgets/check.dart';
import 'package:authentication_ui/screens/forgot_password_screen.dart';
import 'package:authentication_ui/constants/app_colors.dart';
import 'package:authentication_ui/models/user_model.dart';
import 'package:authentication_ui/widgets/custom_button.dart';

class FormFill extends StatefulWidget {
  const FormFill({
    this.user,
    super.key});
  final String? user;
  @override
  State<FormFill> createState() => _FormFillState();
}

class _FormFillState extends State<FormFill> {
  final _formkey=GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController fullnameController = TextEditingController();
  final TextEditingController birthdayController = TextEditingController();
 final TextEditingController yournumController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formkey,
      child: Column(
      
      children: [
         CustomTextFormField(controller: fullnameController, hintText: "Full name",validator: (value){
          if(value==null||value.isEmpty){
          return "Please enter your  name";
          }
         return null;
         },  ),
         
         SizedBox(height: 10,),
         CustomTextFormField(controller:emailController ,hintText: "Email",validator: (value){
          if(value==null||value.isEmpty){
          return "Please enter your email";
          }
         return null;
         },),
          SizedBox(height: 10,),
          CustomTextFormField(controller:birthdayController , hintText: "Birthday",validator: (value){
          if(value==null||value.isEmpty){
          return "Please enter your  Birthday";}}
          ,
          ),
          SizedBox(height: 10,),
          CustomTextFormField(controller:yournumController , hintText: "phone",isphone: true,validator: (value){
          if(value==null||value.isEmpty){
          return "Please enter your  phone";}}
          ,
          ),
          SizedBox(height: 30,),
           CustomButton(
          text: "Creat Accont",
            onPressed: () {
          if (_formkey.currentState!.validate()) {
                UserModel user = users[widget.user!]!;

                user.name = fullnameController.text;
                   user.email = emailController.text;
                  user.phone = yournumController.text;

              Navigator.pushNamed(context, "enter");
          }})
      

          

      ],
    )
    );
  }
}