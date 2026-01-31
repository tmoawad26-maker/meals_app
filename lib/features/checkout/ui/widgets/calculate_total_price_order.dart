import 'package:flutter/material.dart';
import 'package:meals_app/core/utils/custom_text_widget.dart';
class CalculateTotalPriceOrder extends StatelessWidget {
  const CalculateTotalPriceOrder({super.key,
  required this.totalPrice,
    required this.title
  });
    final String title;
  final double totalPrice;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 27,right: 27),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomTextWidget(
            data: title,
            textSize: 18,
            fontWeight: FontWeight.w600,
            color: const Color(0xff3C2F2F),
          ),
          CustomTextWidget(
              data: '\$$totalPrice',
              textSize: 18,
              color: const Color(0xff3C2F2F),
              fontWeight: FontWeight.w600,
            ),
        ],
      ),
    );
  }
}