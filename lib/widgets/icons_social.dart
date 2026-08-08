import 'package:flutter/material.dart';
import 'package:authentication_ui/constants/app_colors.dart';

class IconsSocial extends StatefulWidget {
  const IconsSocial({
    this.image,
    super.key});
  final String? image;
  @override
  State<IconsSocial> createState() => _IconsSocialState();
}

class _IconsSocialState extends State<IconsSocial> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      height: 46,
      padding: EdgeInsets.all(12),
       decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),//Icons.calculate
          color:AppColors.text2,
       ),
       child: Image.asset(widget.image!,alignment: Alignment.center,height: 23.86,width: 24,),
    );
  }
}