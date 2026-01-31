import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:meals_app/core/utils/custom_text_widget.dart';
class FavouritesView extends StatelessWidget {
  const FavouritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Gap(40),
          const Padding(
            padding: EdgeInsets.only(left: 10),
            child: CustomTextWidget(data: 'Favourites Products',
             color: Colors.black,
              fontWeight: FontWeight.w600,
              textSize: 22,
            ),
          ),
          const Gap(15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
            child: ListTile(
              enabled: true,
              title: const Text('Product Name'),
              leading: const Icon(Icons.production_quantity_limits_sharp),
              trailing: const Icon(Icons.remove),
              onTap: (){},
            ),
          )
        ],
      ),
    );
  }
}
