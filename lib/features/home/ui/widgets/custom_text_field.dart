import 'package:flutter/material.dart';
class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.fontWeight,
    this.hintTextColor = Colors.grey,
    this.hintTextSize,
    this.onChanged,
    this.isSecure = false,
    this.labelName,
    this.textFieldColor,
    this.labelColor,
    this.borderSideColor = Colors.white,
    this.controller,
    this.textInputType,
    this.borderColor = Colors.white,
  });
  final String hintText;
  final  Icon ? prefixIcon;
  final Icon ? suffixIcon;
  final FontWeight ? fontWeight;
  final Color ? hintTextColor;
  final double?hintTextSize;
  final Function(String) ? onChanged;
  final bool isSecure;
  final String? labelName;
  final Color?textFieldColor;
  final Color?labelColor;
  final Color?borderSideColor;
  final TextEditingController? controller;
  final TextInputType? textInputType;
  final Color? borderColor;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:    const EdgeInsets.symmetric(horizontal: 10),
      child: TextField(
        keyboardType: textInputType,
        controller: controller,
        obscureText: isSecure,
        onChanged: onChanged,
        decoration: InputDecoration(
          labelText: labelName,
          fillColor: textFieldColor,
          labelStyle:  TextStyle(
            color: labelColor,
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),
            hintText:  hintText,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: borderColor!,
              ),
              borderRadius: BorderRadius.circular(16)
            ),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(
                    color: Colors.blue,
                    width: 2
                )
            )
        ),
      ),
    );
  }
}