import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:meals_app/features/product/ui/widgets/list_product_options_builder.dart';
import 'package:meals_app/features/product/ui/widgets/list_product_toppings_builder.dart';

import '../../../cart/ui/views/cart_view.dart';
import '../widgets/list_product_options.dart';
import '../widgets/list_products_toppings.dart';
import '../widgets/payment_widget.dart';
import '../widgets/product_description.dart';
import '../widgets/product_title.dart';
class ProductDetailsView extends StatefulWidget {
  const ProductDetailsView({super.key});
  @override
  State<ProductDetailsView> createState() => _ProductDetailsViewState();
}

class _ProductDetailsViewState extends State<ProductDetailsView> {
    double value = 0.5;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        body: CustomScrollView(
          slivers: [
             const SliverAppBar(),
            SliverToBoxAdapter(child: ProductDescription(
              currentValue: value,
              onChange: (value) => setState(() {
                this.value = value;
              })
            )),
            const SliverToBoxAdapter(child: Gap(10),),
            const SliverToBoxAdapter(child: ProductTitle(
              productTitle: 'Toppings',
            ),
            ),
            const SliverToBoxAdapter(child: Gap(10),),
            const SliverToBoxAdapter(child: ListProductToppingsBuilder(),),
            const SliverToBoxAdapter(child: Gap(45),),
           const SliverToBoxAdapter(
             child: ProductTitle(productTitle: 'Side options'),
           ),
            const SliverToBoxAdapter(child: Gap(10),),
            const SliverToBoxAdapter(child: ListProductOptionsBuilder(),),
            const SliverToBoxAdapter(child: Gap(15),),
            SliverToBoxAdapter(child: PaymentWidget(
              title: 'Total',
              color: const Color(0xff3C2F2F),
              text: 'Add to cart',
              totalPrice: 18.9,
              onPressed: ()
              {
                Navigator.push(context, MaterialPageRoute(builder:
              (context){
                  return const CartView();
                },
                ),
                );
              },
            ),
            )
          ],
        )
    );
  }
}




