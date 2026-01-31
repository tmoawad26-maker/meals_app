import 'package:flutter/material.dart';
import 'package:meals_app/features/product/data/models/product_details_model.dart';
import 'package:meals_app/features/product/data/services/product_toppings_services.dart';
import 'package:meals_app/features/product/ui/widgets/list_products_toppings.dart';
class ListProductToppingsBuilder extends StatefulWidget {
  const ListProductToppingsBuilder({super.key});

  @override
  State<ListProductToppingsBuilder> createState() => _ListProductToppingsBuilderState();
}

class _ListProductToppingsBuilderState extends State<ListProductToppingsBuilder> {
    var future;
      @override
  void initState() {
    // TODO: implement initState
    super.initState();
    future = ProductToppingsServices().getProductToppings();
  }
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ProductDetailsModel>>(
        future: future,
        builder: (context, snapshot) {
              if(snapshot.hasData)
                {
                  List<ProductDetailsModel> products = snapshot.data!;
                  return ListProducts(listToppings: snapshot.data!);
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