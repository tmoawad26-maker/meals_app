import 'package:flutter/material.dart';
import 'package:meals_app/features/cart/ui/widgets/list_cart_builder.dart';
import '../../../checkout/ui/views/checkout_view.dart';
import '../../../product/ui/widgets/payment_widget.dart';
import '../widgets/list_meals_payment.dart';
class CartView extends StatelessWidget {
  const CartView({super.key});
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
     appBar: AppBar(),
      body: Center(
        child: Column(
          children: [
            const Expanded(child: ListMealsPayments()),
            PaymentWidget(
                title: 'Total',
                totalPrice: 199.4, text: 'Checkout',
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(
                      builder: (context) => const CheckoutView()
                    ),
                    );
                }
            ),
          ],
        )
      ),
    );
  }
}






