import 'package:flutter/material.dart';
import 'package:meals_app/core/utils/custom_text_widget.dart';
class EstimateDeliveryTime extends StatelessWidget {
  const EstimateDeliveryTime({super.key,
  required this.delivery,
    required this.estimateDeliveryTime
  });
    final String delivery , estimateDeliveryTime;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 27 , right: 27),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
            CustomTextWidget(
                data: delivery,
                textSize: 14,
                color: const Color(0xff3C2F2F),
              fontWeight: FontWeight.w600,
            ),
          CustomTextWidget(
            data: estimateDeliveryTime,
            textSize: 14,
            color: const Color(0xff3C2F2F),
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
    );
  }
}