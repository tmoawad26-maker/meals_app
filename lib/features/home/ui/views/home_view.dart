import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:meals_app/features/home/ui/widgets/list_tab_bar_builder.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/list_tab_bars.dart';
import '../widgets/product_item_builder.dart';
class HomeView extends StatelessWidget {
  const HomeView({super.key});



  @override
  Widget build(BuildContext context) {
    return const Skeletonizer(
      enabled: false,
      child: Scaffold(
          body: CustomScrollView(
            slivers: [
              CustomAppBar(),
              SliverToBoxAdapter(child: ListTabBarBuilder(),),
              SliverToBoxAdapter(child: Gap(20),),
              SliverToBoxAdapter(child: ProductItemBuilder(),),
            ],
          )
        ),
    );
  }
}

