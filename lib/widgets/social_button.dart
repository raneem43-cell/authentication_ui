import 'package:flutter/material.dart';
import 'package:authentication_ui/widgets/icons_social.dart';
class SocialButton extends StatelessWidget {
  const SocialButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 202,
      height: 46,
      padding: EdgeInsets.all(0),
      child:Expanded(child: 
       Row(
        children: [
          IconsSocial(image: "assets/icons/google.png"),
          Spacer(),
           IconsSocial(image: "assets/icons/facebook.png"),
          Spacer(),
           IconsSocial(image: "assets/icons/apple.png"),
        ],
      ),),
    );
  }
}