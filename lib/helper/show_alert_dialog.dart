import'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

import '../core/global/theme/app_colors/app_colors_light.dart';
import '../core/utils/custom_elevated_button.dart';
import '../core/utils/custom_text_widget.dart';
showDialogAlert(context) {
  return showDialog(context: context,barrierDismissible: false, builder:
      (context){
    return AlertDialog(
      content: Container(
        width: 340,
        height: 390,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: AppColorsLight.kPrimaryColor,
              radius: 30,
              child: Image.asset('assets/images/success_image.png',
                width: 36.33,
                height: 23.33,
              ),
            ),
            const Gap(10),
            CustomTextWidget(
              data: 'Success!',
              color: AppColorsLight.kPrimaryColor,
              textSize: 30,
              fontWeight: FontWeight.w700,
            ),
            const Gap(10),
            const CustomTextWidget(
              data: 'Your payment was successful. '
                  'A receipt for this purchase has been sent to your email.',
              fontWeight: FontWeight.w400,
              textSize: 14,
              color: Color(0xffBCBBBB),
            ),
            const Gap(15),
            CustomElevatedButton(
              width: 220,
              height: 60,
              radius: 15,
              widget: const CustomTextWidget(
                data: 'Go Back',
                textSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
              colorButton: AppColorsLight.kPrimaryColor,
              onPressed: () => Navigator.pop(context),
            )
          ],
        ),
      ),
    );
  },
  );
}