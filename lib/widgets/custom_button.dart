import 'package:authentication_ui/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:authentication_ui/constants/app_text_styles.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        width: 327,
        height: 52,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.text,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          text,
          style: AppTextStyles.text_buttom,
        ),
      ),
    );
  }
}