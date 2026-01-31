import 'package:flutter/material.dart';
import 'package:meals_app/features/cart/data/models/cart_model.dart';
import 'custom_cart_card.dart';
class ListMealsPayments extends StatelessWidget {
  const ListMealsPayments({super.key,
        this.listCarts
       }
       );
      final List<CartModel>? listCarts;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(itemBuilder: (context, index) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 15, right: 25 , left: 25),
        child: CustomCheckoutCard(cartItem: listCarts![index]),
      );
    },
        itemCount: listCarts!.length,
    );
  }
}

