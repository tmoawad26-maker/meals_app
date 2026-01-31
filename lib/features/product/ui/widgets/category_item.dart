import 'package:flutter/material.dart';

import '../../../../core/utils/custom_text_widget.dart';
class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key,
    required this.productName,
    required this.onAddItem
  });
    final String productName;
    final Function()?onAddItem;
  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.only(top: 12,right: 7,left: 7),
      child: Row(
        children: [
          CustomTextWidget(
            data: productName,
            textSize: 12,
            color: Colors.white,
          ),
          const Spacer(),
          GestureDetector(
            onTap: onAddItem,
            child: const CircleAvatar(
              radius: 8,
              backgroundColor: Color(0xffEF2A39),
              child: Center(
                child: Icon(
                  Icons.add ,
                      color: Colors.white,
                  size: 16,
                ),
              )
            ),
          )
        ],
      ),
    );
  }
}

