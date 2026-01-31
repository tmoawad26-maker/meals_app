import 'package:flutter/material.dart';
import 'package:meals_app/features/home/data/models/category_model.dart';
import 'package:meals_app/features/home/data/services/category_services.dart';
import 'package:meals_app/features/home/ui/widgets/list_tab_bars.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/global/theme/app_colors/app_colors_light.dart';

class ListTabBarBuilder extends StatefulWidget {
  const ListTabBarBuilder({super.key });

  @override
  State<ListTabBarBuilder> createState() => _ListTabBarBuilderState();
}

class _ListTabBarBuilderState extends State<ListTabBarBuilder> {
  var future;
  bool isLoading = true;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    future = CategoryServices().getAllCategories();
  }
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<CategoryModel>>(
          future: future,
          builder: (context, snapshot) {
            if(snapshot.hasData)
              {
                return ListTabBar(listTabs: snapshot.data!);
              }
            else if(snapshot.hasError)
              {
                return const Text('oops there was an error');
              }
            else
              {
                return const Center(child: CircularProgressIndicator(
                  color: Colors.white,
                ),
                );
              }
          },
      );
  }
}
