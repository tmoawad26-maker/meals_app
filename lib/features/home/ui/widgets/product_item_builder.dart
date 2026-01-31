import 'package:flutter/material.dart';
import 'package:meals_app/features/home/data/models/category_model.dart';
import 'package:meals_app/features/home/data/models/product_model.dart';
import 'package:meals_app/features/home/data/services/api_services/product_services.dart';
import 'package:meals_app/features/home/ui/widgets/list_tab_bar_builder.dart';
import 'package:meals_app/features/home/ui/widgets/list_tab_bars.dart';
import 'package:meals_app/features/home/ui/widgets/tab_bar_widget.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'create_grid_view.dart';
class ProductItemBuilder extends StatefulWidget {
  const ProductItemBuilder({super.key});

  @override
  State<ProductItemBuilder> createState() => _ProductItemBuilderState();
}

class _ProductItemBuilderState extends State<ProductItemBuilder> {
  var future;
  bool isLoading = true;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    future = ProductServices().getAllProducts();
  }
  @override
  Widget build(BuildContext context) {
    return  FutureBuilder<List<ProductModel>>(
          future: future,
          builder: (context, snapshot) {
            if(snapshot.hasData)
              {
                return CreateGridView(products: snapshot.data!);
              }
            else if(snapshot.hasError)
              {
                return const Text('There was as error');
              }
            else
              {
               return const Center(child: CircularProgressIndicator(),);
              }
          },
      );
  }
}