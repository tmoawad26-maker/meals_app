import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:meals_app/core/global/theme/app_colors/app_colors_light.dart';
import 'package:meals_app/core/utils/custom_text_widget.dart';
import 'package:meals_app/core/utils/custom_elevated_button.dart';
import 'package:meals_app/features/cart/data/models/cart_model.dart';
import 'package:meals_app/features/product/data/models/product_details_model.dart';
class CustomCheckoutCard extends StatefulWidget {
  const CustomCheckoutCard({super.key, required this.cartItem});
      final CartModel cartItem;
  @override
  State<CustomCheckoutCard> createState() => _CustomCheckoutCardState();
}

class _CustomCheckoutCardState extends State<CustomCheckoutCard> {

       int itemCount = 1;
       double value = 0.0;
       ProductDetailsModel? productDetailsModel;

  @override
  Widget build(BuildContext context) {
    return  SizedBox(
      width: 386,
      height: 185,
      child: Card(
        child: Column(
          children: [
            Row(
              children: [
                const Gap(16),
                CachedNetworkImage(
                      imageUrl: productDetailsModel!.image,
                      width: 111,
                      height: 102.18,
                      ),
              const Spacer(),
                Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: CustomElevatedButton(
                    widget:  const CustomTextWidget(
                      data: '-',
                      textSize: 22,
                      color: AppColorsLight.textElevatedButtonColor,
                    ),
                    onPressed: (){
                     setState(() {
                      itemCount == 1 ? itemCount = 1  : itemCount--;
                     });
                    },
                    colorButton: AppColorsLight.kPrimaryColor,
                    width: 39,
                    height: 43,
                  ),
                ),
                 Padding(
                  padding: const EdgeInsets.only(left: 15 , right: 15),
                  child: CustomTextWidget(data: '$itemCount'),
                ),
                CustomElevatedButton(
                  widget:  const CustomTextWidget(
                      data: '+',
                      textSize: 22,
                      color: AppColorsLight.textElevatedButtonColor,
                  ),
                  onPressed: (){
                   setState(() {
                     itemCount++;
                   });
                  },
                  colorButton: AppColorsLight.kPrimaryColor,
                  width: 39,
                  height: 43,
                ),
              ],
            ),
            Row(
              children: [
               const  Gap(16),
                 CustomTextWidget(
                   data: '${widget.cartItem.quantity}' ,
                  fontWeight: FontWeight.w800,
                ),
                const Spacer(),
                CustomElevatedButton(
                  widget: const CustomTextWidget(
                      data: 'Remove',
                    textSize: 18,
                    color: AppColorsLight.textElevatedButtonColor,
                  ),
                  onPressed: (){},
                  width: 154,
                  height: 43,
                  radius: 16,
                  colorButton: AppColorsLight.kPrimaryColor,
                ),
              ],
            ),
             Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 16),
                child: CustomTextWidget(
                  data: '${widget.cartItem.spicy}',
                  textSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
