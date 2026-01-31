import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

import '../../../../core/utils/custom_text_widget.dart';
class SavePaymentOrder extends StatelessWidget {
  const SavePaymentOrder({
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.check_box , color: Colors.redAccent,),
        Gap(10),
        CustomTextWidget(
          data: 'Save card details for future payments',
          color: Color(0xff808080),
          textSize: 16,
          fontWeight: FontWeight.w400,
        ),

      ],
    );
  }
}