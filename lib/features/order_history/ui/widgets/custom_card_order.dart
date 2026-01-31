import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:meals_app/core/global/theme/app_colors/app_colors_light.dart';
import 'package:meals_app/core/utils/custom_elevated_button.dart';
import 'package:meals_app/core/utils/custom_text_widget.dart';
class CustomCardOrder extends StatelessWidget {
  const CustomCardOrder({super.key,
  required this.title,
    required this.image,
    required this.price,
    required this.quantity
  });
   final String image , title , quantity;
   final double price;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 386,
      height: 185,
      child: Card(
        child: Column(
          children: [
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: Image.asset(
                    image,
                  width: 100,height: 100,),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.only(bottom: 10 , right: 16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomTextWidget(data: title ,),
                       CustomTextWidget(data: 'Q:$quantity',),
                       CustomTextWidget(data: 'price: \$$price')
                    ],
                  ),
                )
              ],
            ),
            const Gap(10),
            CustomElevatedButton(
                width: double.infinity,
                height: 43,
                widget: const CustomTextWidget(
                    data: 'Order again',
                    color: AppColorsLight.textColor,
                      textSize: 20,
                ),
                colorButton: Colors.grey.withOpacity(0.5),
                onPressed: () {}
            )
          ],
        ),
      ),
    );
  }
}


