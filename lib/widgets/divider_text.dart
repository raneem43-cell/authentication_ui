import 'package:authentication_ui/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:authentication_ui/constants/app_text_styles.dart';

class DividerText extends StatelessWidget {
  const DividerText({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Divider()),
          Text("Or sign in with",style: AppTextStyles.text2,),
        Expanded(child: Divider()),
      ],
    );
  }
}