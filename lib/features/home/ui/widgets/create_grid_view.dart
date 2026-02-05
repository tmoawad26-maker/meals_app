import 'package:flutter/material.dart';
import 'package:meals_app/features/home/data/models/category_model.dart';
import 'package:meals_app/features/home/data/models/product_model.dart';
import 'custom_card_view.dart';
class CreateGridView extends StatelessWidget {
  const CreateGridView({super.key,required this.products});
  final List<ProductModel> products;

  @override
  Widget build(BuildContext context) {
    return  GridView.builder(
        shrinkWrap: true,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 2,
            crossAxisSpacing: 2,
            childAspectRatio: 4/6.8
        ),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: CustomCardView(
                productModel: products[index]
            ),
          );
        },
        itemCount: products.length
    );
  }
}


