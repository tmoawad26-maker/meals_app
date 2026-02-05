import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:meals_app/core/utils/custom_text_widget.dart';
import 'package:meals_app/features/home/data/models/product_model.dart';
import '../../../../core/global/theme/app_colors/app_colors_light.dart';
import '../../../product/ui/views/product_details_view.dart';

class CustomCardView extends StatefulWidget {
  const CustomCardView({super.key, required this.productModel});
  final ProductModel productModel;

  @override
  State<CustomCardView> createState() => _CustomCardViewState();
}

class _CustomCardViewState extends State<CustomCardView> {
  bool isFavourite = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(
            builder: (context) {
              return const ProductDetailsView();
            },
        )
        );
      },
      child: Card(
        elevation: 7,
        shadowColor: Colors.grey,
         shape: RoundedRectangleBorder(
           borderRadius: BorderRadius.circular(16),
         ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: CachedNetworkImage(
                imageUrl: widget.productModel.image,
                placeholder: (context, url) =>
                const Center(child: CircularProgressIndicator()),
                errorWidget: (context, url, error) =>
                const Icon(Icons.error , color: Colors.red,),
                width: 120,
                height: 120,
              )
            ),
             const  Gap(5),
              Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: CustomTextWidget(
                    data: widget.productModel.productName ,
                    textSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
             Align(
               alignment: Alignment.topLeft,
               child: Padding(
                 padding: const EdgeInsets.only(left: 10),
                 child: CustomTextWidget(
                   data: widget.productModel.desc,
                   textSize: 16,
                   fontWeight: FontWeight.w400,
                 ),
               ),
             ),
             Row(
              children: [
                const Gap(10),
                const Icon(Icons.star , color: Colors.orange,),
                const Gap(5),
                CustomTextWidget(data: widget.productModel.rate,
                  fontWeight: FontWeight.w500,
                  textSize: 16,
                  ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: IconButton(
                    onPressed: ()
                    {
                      setState(() {
                        isFavourite = !isFavourite;
                      });
                    },
                      icon: Icon(
                        size: 20,
                        isFavourite ? Icons.favorite : Icons.favorite_border,
                           color: isFavourite ?
                           AppColorsLight.kPrimaryColor : Colors.grey,
                      )
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}



