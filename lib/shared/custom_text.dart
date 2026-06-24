import 'dart:ffi';

import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({super.key, required this.text, this.color,  this.size,  this.weight});

  final String text;
  final Color? color;
  final double? size;
  final FontWeight? weight;



  @override
  Widget build(BuildContext context) {
    return Text(
      overflow: TextOverflow.ellipsis ,
      maxLines: 2,
      textScaler: TextScaler.linear(1.0),
      text,
      style: TextStyle(

        fontSize: size,
        color: color,
        fontWeight: weight,
      ),

    );
  }
}
