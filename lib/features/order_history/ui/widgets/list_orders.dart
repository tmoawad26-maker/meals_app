import 'package:flutter/material.dart';
import 'custom_card_order.dart';
class ListOrders extends StatelessWidget {
  const ListOrders({super.key});
  final List<CustomCardOrder> listOrders = const
      [
        CustomCardOrder(
          price: 193.2,
          title: 'Hamburger',
          image: 'assets/images/ham_burger_3.png',
          quantity: '23',
        ),
    CustomCardOrder(
      price: 193.2,
      title: 'Hamburger',
      image: 'assets/images/ham_burger_3.png',
      quantity: '23',
    ),
    CustomCardOrder(
      price: 193.2,
      title: 'Hamburger',
      image: 'assets/images/ham_burger_3.png',
      quantity: '23',
    ),
    CustomCardOrder(
      price: 193.2,
      title: 'Hamburger',
      image: 'assets/images/ham_burger_3.png',
      quantity: '23',
    ),
    CustomCardOrder(
      price: 193.2,
      title: 'Hamburger',
      image: 'assets/images/ham_burger_3.png',
      quantity: '23',
    ),
    CustomCardOrder(
      price: 193.2,
      title: 'Hamburger',
      image: 'assets/images/ham_burger_3.png',
      quantity: '23',
    ),
    CustomCardOrder(
      price: 193.2,
      title: 'Hamburger',
      image: 'assets/images/ham_burger_3.png',
      quantity: '23',
    ),
      ];
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemBuilder: (context , index)
        {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 20),
              child: listOrders[index],
            );
        },
      itemCount: listOrders.length,
    );
  }
}