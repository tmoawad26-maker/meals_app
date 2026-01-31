import 'package:flutter/material.dart';
import 'package:meals_app/features/home/data/models/category_model.dart';
import 'package:meals_app/features/home/ui/widgets/tab_bar_widget.dart';

import '../../data/models/tab_bar_model.dart';
class ListTabBar extends StatefulWidget {
  const ListTabBar({
    super.key,
    required this.listTabs,
  });
  final List<CategoryModel> listTabs;
  @override
  State<ListTabBar> createState() => _ListTabBarState();
}

class _ListTabBarState extends State<ListTabBar> {
  int currentIndex = 0;


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context , index)
        {
          return Padding(
              padding: const EdgeInsets.only(left: 16),
              child:  GestureDetector(
                onTap: ()
                {
                  setState(() {
                    currentIndex = index;

                  });
                },
                child: TabBarWidget(
                    currentIndex: currentIndex,
                    tabsIndex: index,
                    listCategories: widget.listTabs)
              )
          );
        },
        itemCount: widget.listTabs.length,
      ),
    );

  }
}

