import 'package:flutter/material.dart';

import '../../../../core/utils/custom_text_widget.dart';
class TitleOrderWidget extends StatelessWidget {
  const TitleOrderWidget({
    super.key,
    required this.title
  });
      final String title;
  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.only(left: 10),
      child: CustomTextWidget(
        data: title,
        fontWeight: FontWeight.w600,
        textSize: 20,
        color: const Color(0xff3C2F2F),
      ),
    );
  }
}