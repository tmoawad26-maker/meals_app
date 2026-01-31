import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:meals_app/core/global/theme/app_colors/app_colors_light.dart';
import 'package:meals_app/core/utils/custom_text_widget.dart';
class ProductDescription extends StatelessWidget {
  const ProductDescription({super.key,
    required this.currentValue ,
    required this.onChange});
   final double currentValue;
   final Function(double) ?onChange;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Image.asset(
          'assets/images/components_burger.png',
          width: 217,
          height: 270,
        ),
        Column(
          children: [
            const Row(
              children: [
                CustomTextWidget(
                  data: 'Customize',
                  textSize: 16,
                  fontWeight: FontWeight.w800,
                ),
                Gap(3),
                CustomTextWidget(
                  data: 'Your Burger',
                  textSize: 16,
                  color: Color(0xff3C2F2F),
                ),
              ],
            ),
            const Gap(10),
            const CustomTextWidget(
                data: 'to Your Tastes. Ultimate',
              color: Color(0xff3C2F2F),
            ),
            const Gap(5),
            const CustomTextWidget(
              data: 'Experience',
              color: Color(0xff3C2F2F),
            ),
            const Gap(10),
            const CustomTextWidget(
                data: 'Spicy',
                color: Color(0xff3C2F2F),
                textSize: 14,
                fontWeight: FontWeight.w500,
            ),
            Slider(value: currentValue,
                activeColor: AppColorsLight.kPrimaryColor,
                inactiveColor: AppColorsLight.kHintTextColor,
                min: 0,
                max: 20,
                divisions: 2,
                onChanged:  onChange,
            ),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CustomTextWidget(data: '🥶' ,
                  textSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.blue,
                ),
                Gap(100),
                CustomTextWidget(
                  data: '🌶️',textSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.blue,
                )
              ],
            )
          ],
        )
      ],
    );
  }
}