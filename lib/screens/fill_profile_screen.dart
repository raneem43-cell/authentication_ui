import 'package:flutter/material.dart';
import 'package:authentication_ui/constants/app_colors.dart';
import 'package:authentication_ui/constants/app_text_styles.dart';
import 'package:authentication_ui/widgets/form_fill.dart';
class FillProfileScreen extends StatefulWidget {
  const FillProfileScreen({super.key});

  @override
  State<FillProfileScreen> createState() => _FillProfileScreenState();
}

class _FillProfileScreenState extends State<FillProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final String key =
      ModalRoute.of(context)!.settings.arguments as String;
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
             "fill profile",
            style: AppTextStyles.heading,
            ),
           ),
            SizedBox(height: 5,)
            ,Text("Sign up now and start exploring all that our \n app has to offer. We're excited to welcome\n you to our community!",style: AppTextStyles.text2,),
             SizedBox(height: 15,),
            Image.asset("assets/images/profile.png",height: 120,width: 120,alignment: Alignment.center,),
             SizedBox(height: 15,),

            FormFill(user: key,),

             ]
             )
          )
        ));
  }
}