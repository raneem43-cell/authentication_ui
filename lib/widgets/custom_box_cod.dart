import 'package:flutter/material.dart';
import 'package:authentication_ui/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'dart:math';
class CustomBoxCod extends StatefulWidget {
  const CustomBoxCod({this.num
    ,super.key});
  final int? num;
  @override
  State<CustomBoxCod> createState() => _CustomBoxCodState();
}

class _CustomBoxCodState extends State<CustomBoxCod> {
  static List<int> numbers=[];
  @override
  Widget build(BuildContext context) {
     return Container(
      height: 80,
      width: 75.75,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
      
       
        borderRadius: BorderRadius.circular(16),
        color: AppColors.border_TEXT_FORM
        
      ),
    child:TextFormField(
      maxLength: 1,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        
        border: InputBorder.none,
        counterText: "",
       ),
      onSaved: (value) {
                  numbers.add(int.parse(value!));
                },
    )
    );
  }
}