import 'package:flutter/material.dart';
import 'package:meals_app/features/cart/data/models/cart_model.dart';
import 'package:meals_app/features/cart/data/services/add_cart_services.dart';
import 'package:meals_app/features/cart/ui/widgets/list_meals_payment.dart';
class ListCartsBuilder extends StatefulWidget {
  const ListCartsBuilder({super.key});

  @override
  State<ListCartsBuilder> createState() => _ListCartsBuilderState();
}

class _ListCartsBuilderState extends State<ListCartsBuilder> {
  var future;
  @override
  void initState() {
    // TODO: implement initState
   future =  AddCardService().postCardItems();
    super.initState();

  }
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<CartModel>>(
        future: future,
        builder: (context, snapshot) {
            if(snapshot.hasData)
              {
                List<CartModel>  carts = snapshot.data!;
                return ListMealsPayments(listCarts: carts);
              }
            else if(snapshot.hasError)
              {
                return const Text('oops there was an error');
              }
            else
              {
                return const Center(child: CircularProgressIndicator(),);
              }
        },
    );
  }
}