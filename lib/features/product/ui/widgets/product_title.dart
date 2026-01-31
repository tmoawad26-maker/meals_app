import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:meals_app/core/utils/custom_text_widget.dart';

import 'custom_top_card.dart';
class ProductTitle extends StatelessWidget {
  const ProductTitle({super.key, required this.productTitle});
  final String productTitle;

  @override
  Widget build(BuildContext context) {
    return   Row(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: CustomTextWidget(
            data: productTitle,
            textSize: 18,
            color: const Color(0xff3C2F2F),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

