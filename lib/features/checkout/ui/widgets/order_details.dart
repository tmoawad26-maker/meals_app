import 'package:flutter/material.dart';
import 'package:meals_app/core/utils/custom_text_widget.dart';
class OrderDetails extends StatelessWidget {
  const OrderDetails({super.key,
      required this.orderDetails,
    required this.price,
  });

    final String orderDetails;
    final double price;
  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.only(left: 27 , right: 27),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomTextWidget(
            data: orderDetails,
            fontWeight: FontWeight.w400,
            textSize: 18,
            color:  const Color(0xff7D7D7D),
          ),
           CustomTextWidget(
             data: '\$$price',
             fontWeight: FontWeight.w400,
             textSize: 18,
             color:  const Color(0xff7D7D7D),
           ),

        ],
      ),
    );
  }
}

