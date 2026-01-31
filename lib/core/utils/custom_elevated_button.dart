import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:meals_app/core/utils/custom_text_widget.dart';


class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    required this.onPressed,
    this.colorButton,
    this.width,
    this.height,
    this.radius = 12,
    this.widget
  });
  final Function()?onPressed;
  final Color? colorButton;
  final double? width , height , radius;
  final Widget?widget;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: ElevatedButton(
          onPressed: onPressed,
          style: ButtonStyle(
              backgroundColor:  WidgetStatePropertyAll(
                colorButton,
              ),
              shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(radius!)
                  )
              ),
              minimumSize:  WidgetStatePropertyAll(
                  Size(width!, height!)
              )
          ),
          child:  Align(
            alignment: Alignment.center,
            child: widget
          )
          )
      );
  }
}
