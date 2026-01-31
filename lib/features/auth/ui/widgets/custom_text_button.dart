import 'package:flutter/material.dart';

import '../../../../core/utils/custom_text_widget.dart';
class CustomTextButton extends StatelessWidget {
  const CustomTextButton({
    super.key,
    required this.text,
    required this.onPressed
  });
  final String text;
  final Function()?onPressed;
  @override
  Widget build(BuildContext context) {
    return TextButton(
        onPressed: onPressed,
        child:  CustomTextWidget(data: text,textSize: 18)
    );
  }
}