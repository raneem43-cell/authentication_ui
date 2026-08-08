import 'package:flutter/material.dart';
import 'package:authentication_ui/constants/app_colors.dart';

class CustomHome extends StatelessWidget {
  const CustomHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Text("home"),
    );
  }
}