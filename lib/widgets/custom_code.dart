import 'package:flutter/material.dart';
import 'package:authentication_ui/widgets/custom_box_cod.dart';
import 'dart:math';
class CustomCode extends StatefulWidget {
  const CustomCode({super.key});

  @override
  State<CustomCode> createState() => _CustomCodeState();
}

class _CustomCodeState extends State<CustomCode> {
  void main() {
  Random random = Random();

  List<int> numbers = [];

  for (int i = 0; i < 4; i++) {
    numbers.add(random.nextInt(10)); 
  }

  print(numbers);
}
  @override
  Widget build(BuildContext context) {
    return Container(
       width: 327,
      height: 80,
      child: Row(
        children: [
          CustomBoxCod(),
          SizedBox(width: 8,),
          CustomBoxCod(),
          SizedBox(width: 8,),
          CustomBoxCod(),
          SizedBox(width: 8,),
          CustomBoxCod(),
          
        ],
      ),
    );
  }
}