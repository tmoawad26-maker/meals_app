import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

import '../widgets/list_orders.dart';
class OrderHistory extends StatelessWidget {
  const OrderHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: const Center(
        child: Column(
          children: [
              Expanded(child: ListOrders())
          ],
        ),
      ),
    );
  }
}
