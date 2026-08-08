import 'package:flutter/material.dart';
import 'package:authentication_ui/constants/app_colors.dart';

class LogoApp extends StatefulWidget {
  const LogoApp({
  required  this.h,
   required this.w,
   required this.size,



    super.key});
  final double? h;
  final double? w;
  final double? size;
  @override
  State<LogoApp> createState() => _LogoAppState();
}

class _LogoAppState extends State<LogoApp> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.h,
      width: widget.w,
      child:  Row(
        children: [
          Image.asset("assets/images/logo.png",height: widget.h,width: widget.h)
          ,SizedBox(width: 10,),
          Text("Docdoc",style: TextStyle( fontSize:widget.size ,fontFamily: 'Inter', color: AppColors.text3,))
        ],
      ),
    );
  }
}
