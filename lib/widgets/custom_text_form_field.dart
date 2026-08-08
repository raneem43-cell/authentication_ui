import 'dart:math';

import 'package:authentication_ui/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:country_code_picker/country_code_picker.dart';
class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({super.key
  ,this.controller,
  this.hintText,
  this.obscureText=false,
  this.validator,
  this.isphone=false,
  });

  final TextEditingController? controller;
  final String? hintText;
  final bool obscureText;
  final String? Function(String?)? validator;
 final bool isphone;
  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  @override
  
  Widget build(BuildContext context) {
    return Container(
      height: 85,
      width: 327,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColors.border_TEXT_FORM
      ),
    child:widget.isphone?
      Row(
  children: [
    CountryCodePicker(
      onChanged: (country) {
        print(country.code);     
        print(country.dialCode);  
      },
      initialSelection: 'EG',
      favorite: const ['+20', 'EG'],
      showCountryOnly: false,
      showOnlyCountryWhenClosed: false,
      alignLeft: false,
    ),

    Expanded(
      child: TextFormField(
        validator: widget.validator, 
      controller:widget.controller,
       obscureText:widget.obscureText,
       decoration: InputDecoration(
        hintText: widget.hintText,
        border: InputBorder.none,
        
       ),
        keyboardType: TextInputType.phone,
        
      ),
    ),
  ],
)
    :TextFormField(
      validator: widget.validator, 
      controller:widget.controller,
       obscureText:widget.obscureText,
       decoration: InputDecoration(
        hintText: widget.hintText,
        border: InputBorder.none,
       ),
    ));

  }
}