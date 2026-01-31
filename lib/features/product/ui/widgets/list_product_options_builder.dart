import 'package:flutter/material.dart';
import 'package:meals_app/features/product/data/models/product_details_model.dart';
import 'package:meals_app/features/product/data/services/product_options_services.dart';
import 'package:meals_app/features/product/ui/widgets/list_product_options.dart';

import '../../../../core/global/theme/app_colors/app_colors_light.dart';
class ListProductOptionsBuilder extends StatefulWidget {
  const ListProductOptionsBuilder({super.key});

  @override
  State<ListProductOptionsBuilder> createState() => _ListProductOptionsBuilderState();
}

class _ListProductOptionsBuilderState extends State<ListProductOptionsBuilder> {
  var future;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    future = ProductOptionsServices().getProductOptions();
  }
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ProductDetailsModel>>(
        future: future,
        builder: (context, snapshot) {
                if(snapshot.hasData)
                  {
                    return ListProductOptions(options: snapshot.data!);
                  }
                else if(snapshot.hasError)
                  {
                    return const Text('oops there was an error');
                  }
                else
                  {
                    return const Center(child: CircularProgressIndicator(
                      color: AppColorsLight.primaryAppColor,
                    ),);
                  }
        },
    );
  }
}