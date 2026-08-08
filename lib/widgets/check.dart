import 'package:authentication_ui/constants/app_colors.dart';
import 'package:flutter/material.dart';
class Check extends StatefulWidget {
  const Check({super.key});

  @override
  State<Check> createState() => _CheckState();
}

class _CheckState extends State<Check> {
 bool  isChecked=false;
  @override
   Widget build(BuildContext context) {
    return Container(
  width: 24,
  height: 24,
  alignment: Alignment.centerLeft,
  child: 
     Checkbox(
      shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(4),
      
      ),
      value: isChecked,
      activeColor:  AppColors.check,
      checkColor: AppColors.background,
      side: BorderSide(
      color: Colors.grey,
      width: 2,
      ),
  
      onChanged: (value) {
        setState(() {
          isChecked = value!;
        });
      },
    
    ));
   }
  
}