import 'package:flutter/material.dart';
import 'package:meals_app/features/product/data/models/product_details_model.dart';

import '../../data/models/product_model_data.dart';
import 'custom_top_card.dart';

class ListProducts extends StatelessWidget {
  const ListProducts({super.key,required this.listToppings});
    final List<ProductDetailsModel> listToppings;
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
                  productModel: listToppings[index],
                  selectedIndexToppings: index,
                    // addItem: () =>
              ),
            );
          },
        itemCount: listToppings.length,
      ),
    );
  }
}

