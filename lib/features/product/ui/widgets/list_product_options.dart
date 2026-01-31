import 'package:flutter/material.dart';
import 'package:meals_app/features/product/data/models/product_details_model.dart';
import 'custom_top_card.dart';
class ListProductOptions extends StatelessWidget {
  const ListProductOptions({super.key, required this.options});
    final List<ProductDetailsModel> options;
  @override
  Widget build(BuildContext context) {
   return SizedBox(
     height: 99,
     child: ListView.builder(
       scrollDirection: Axis.horizontal,
         itemBuilder: (context, index) {
            return Padding(
                padding: const EdgeInsets.only(left: 30),
              child: CustomTopCard(
                productModel: options[index],
                // addItem: () => ,
                selectedIndexOptions: index,
              ),
            );
         },
          itemCount: options.length,
     ),
   );
  }
}


