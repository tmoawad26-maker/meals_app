import 'package:flutter/material.dart';
import 'package:meals_app/features/home/data/models/category_model.dart';

import '../../../../core/global/theme/app_colors/app_colors_light.dart';
import '../../../../core/utils/custom_text_widget.dart';
import '../../data/models/tab_bar_model.dart';
class TabBarWidget extends StatelessWidget {
  const TabBarWidget({
    super.key,
    required this.currentIndex,
    required this.listCategories,
     required this.tabsIndex,
  });

  final int currentIndex;
  final List<CategoryModel> listCategories;
  final int tabsIndex;
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      width: 75,
      height: 50,
      decoration: BoxDecoration(
          color:  currentIndex == tabsIndex ? AppColorsLight.kPrimaryColor :
          Colors.grey.withOpacity(0.5),
          borderRadius: BorderRadius.circular(16),
          boxShadow:  [
            BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                offset: const Offset(1,0 ),
                blurRadius: 10.0
            )
          ]
      ),
      child:  Align(
        alignment: Alignment.center,
        child: CustomTextWidget(
          data: listCategories![tabsIndex!].categoryName,
          textSize: 16,
          color: currentIndex ==  tabsIndex ?
          Colors.white : Colors.black,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}