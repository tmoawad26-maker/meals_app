import 'package:flutter/material.dart';
import 'package:meals_app/features/favourites/views/favourites_view.dart';
import 'package:meals_app/features/profile/ui/widgets/profile_view_builder.dart';
import '../../../../core/global/theme/app_colors/app_colors_light.dart';
import '../../../cart/ui/views/cart_view.dart';
import '../../../home/ui/views/home_view.dart';
import '../../../order_history/ui/views/order_history.dart';
import '../../../product/ui/views/product_details_view.dart';
import '../../../profile/ui/views/profile_view.dart';
class RootView extends StatefulWidget {
  const RootView({super.key});
  static String id = 'home view';
  @override
  State<RootView> createState() => _RootViewState();
}

class _RootViewState extends State<RootView> {
     late PageController controller;
     int currentScreen = 0;
      late  List<Widget> screens;
      late List<BottomNavigationBarItem> items;
      @override
  void initState() {
        screens =  const [
          HomeView(),
          ProductDetailsView(),
          FavouritesView(),
          CartView(),
          OrderHistory(),
          ProfileViewBuilder()
        ];
        controller = PageController(initialPage: currentScreen);
        // list of bottomNavigationBarItem
        items = const [
          BottomNavigationBarItem(icon:  Icon(Icons.home),label: 'Home'),
        BottomNavigationBarItem(  icon:  
        Icon(Icons.production_quantity_limits),label: 'Product Details'),
            BottomNavigationBarItem(icon:   Icon(Icons.favorite_border),
                label: 'Favourites'),
              BottomNavigationBarItem(
                  icon:  Icon(Icons.add_shopping_cart),
                  label: 'cart'),
                BottomNavigationBarItem(
                    icon: Icon(Icons.shopping_cart),
                label: 'OrderHistory'
                ),
          BottomNavigationBarItem(icon:  Icon(Icons.person),
                  label: 'Profile')
        ];
    super.initState();
  }
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return   Scaffold(
      body: PageView(
        controller: controller,
        children: screens
      ),
      bottomNavigationBar: Container(
    margin: const EdgeInsets.only(top: 12),
    decoration: BoxDecoration(
    color: AppColorsLight.kPrimaryColor,
    borderRadius: BorderRadius.circular(12)
    ),
    child: BottomNavigationBar(
      currentIndex: currentScreen,
      onTap: (index)
        {
          setState(() {
            currentScreen = index;
          });
          controller.jumpToPage(currentScreen);
        },
      items: List.generate(items.length , (index) => items[index])
    ),
    )
    );
  }
}


