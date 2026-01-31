import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:meals_app/core/global/theme/app_colors/app_colors_light.dart';
import 'package:meals_app/core/utils/custom_text_widget.dart';
import 'package:meals_app/core/utils/custom_elevated_button.dart';
class PaymentWidget extends StatelessWidget {
  const PaymentWidget({super.key,
    required this.totalPrice,
    required this.text,
    required this.onPressed,
    required this.title,
    this.color
  });
  final double totalPrice;
  final String text;
  final Function()? onPressed;
  final Color? color;
  final String title;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: CustomTextWidget(
                    data: title,
                    color: color,
                   textSize: 18,
                    fontWeight: FontWeight.w600,
                ),
              ),
              const Gap(3),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Row(
                  children: [
                     CustomTextWidget(data: '\$',
                      color: AppColorsLight.kPrimaryColor,textSize: 32,),
                    CustomTextWidget(
                      data: '$totalPrice',
                      fontWeight: FontWeight.w600,
                      textSize: 32,
                    ),
                  ],
                ),
              )
            ],
          ),
          const Spacer(),
          CustomElevatedButton(
            onPressed: onPressed,
            colorButton: AppColorsLight.kPrimaryColor,
            widget: CustomTextWidget(
                data: text,
              textSize: 18,
              color: AppColorsLight.textElevatedButtonColor,
            ),
            width: 200,
            height: 70,
          )
        ],
      ),
    );
  }
}

