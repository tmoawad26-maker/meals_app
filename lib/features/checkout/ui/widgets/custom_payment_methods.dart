import 'package:flutter/material.dart';
import 'package:meals_app/core/utils/constants.dart';
import 'package:meals_app/core/utils/custom_text_widget.dart';
class CustomPaymentMethods extends StatelessWidget {
  const CustomPaymentMethods({super.key,
    required this.title,
    required this.image,
    this.subTitle = '',
    this.imageWidth,
    this.imageHeight,
    this.listTileColor,
    this.icon,
    this.textTitleColor,
    this.textSubTitleColor
  });
    final String image , title;
    final String subTitle;
    final Color ?listTileColor;
    final  double? imageWidth , imageHeight;
    final Icon? icon;
    final Color? textTitleColor;
    final Color? textSubTitleColor;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 15,right: 15),
      child: ListTile(
        onTap: (){},
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12)
        ),
        tileColor: listTileColor,
       leading: Image.asset(
         image,
          width: imageWidth!,
          height: imageHeight!,
       ),
        subtitle:  CustomTextWidget(
          data: subTitle,
          color: textSubTitleColor,
          textSize: 14,
          fontWeight: FontWeight.w500,
        ),
        title: Padding(
          padding: const EdgeInsets.only(top: 16),
          child: CustomTextWidget(
            data: title,
            textSize: 20,
            fontWeight: FontWeight.w500,
            color: textTitleColor,
          ),
        ),
        trailing:  Padding(
          padding: const EdgeInsets.only(right: 12),
          child: icon,
        ),
      ),
    );
  }
}