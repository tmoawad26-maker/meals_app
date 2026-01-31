import 'package:flutter/material.dart';
class CustomTextWidget extends StatelessWidget {
  const CustomTextWidget({
    super.key,
    required this.data,
    this.textSize,
    this.color,
    this.fontWeight
  });
    final String data;
    final double ?textSize;
   final  Color ?color;
   final FontWeight ?fontWeight;
  @override
  Widget build(BuildContext context) {
    return  Text( data,
      style:  TextStyle(
          color: color,
          fontSize: textSize,
          fontWeight: fontWeight
      ),
    );
  }
}