import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:meals_app/features/product/data/models/product_details_model.dart';
import 'category_item.dart';
class CustomTopCard extends StatelessWidget {
  const CustomTopCard({
    super.key,
    required this.productModel,
     this.addItem,
     this.selectedIndexToppings,
     this.selectedIndexOptions
  });
  final ProductDetailsModel productModel;
    final Function()? addItem;
    final int? selectedIndexToppings , selectedIndexOptions;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 84,
      height: 99,
      decoration: BoxDecoration(
        color: const Color(0xff3C2F2F),
        borderRadius: BorderRadius.circular(16),
        boxShadow:  [
          BoxShadow(
            color: Colors.grey.withOpacity(0.6),
            offset: const Offset(0, 0),
            blurRadius: 10.0,
          )
        ]
      ),
      child: Column(
        children: [
          Container(
            width: 84,
            height: 61,
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16)
            ),
            child:  CachedNetworkImage(
                imageUrl: productModel.image,
                placeholder: (context, url) =>
                    const Center(child: CircularProgressIndicator()),
                errorWidget: (context, url, error) =>
                    const Icon(Icons.error,
                  color: Colors.red,
                    ),
                width: 55,
                height: 45.91,
                fit: BoxFit.fill,
            )
          ),
           CategoryItem(
             productName: productModel.name,
             onAddItem: addItem,
           ),
        ],
      ),
    );
  }
}


