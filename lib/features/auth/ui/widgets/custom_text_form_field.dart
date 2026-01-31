import 'package:flutter/material.dart';

import '../../../../core/global/theme/app_colors/app_colors_light.dart';
class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.fontWeight,
    this.hintTextSize,
    this.onChanged,
    this.isSecure = false,
  });
  final  Icon ? prefixIcon;
  final Icon ? suffixIcon;
  final FontWeight ? fontWeight;
  final double?hintTextSize;
  final Function(String) ? onChanged;
  final bool isSecure;
  final String hintText;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:   const EdgeInsets.symmetric(horizontal: 10),
      child: TextFormField(
        obscureText: isSecure,
        validator: (data)
        {
          if(data!.isEmpty)
          {
           return 'Please  Fill  $hintText';
          }
        },
        onChanged: onChanged,
        cursorColor: Colors.white,
        decoration: InputDecoration(
          hintText: hintText,
          filled: true,
            fillColor: AppColorsLight.kPrimaryColor,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(
                color: Colors.white
              )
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