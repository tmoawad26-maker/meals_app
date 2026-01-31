import 'package:meals_app/features/product/data/models/product_details_model.dart';

class CartModel
{
  final int productId;
  final int quantity;
  final double spicy;
  final List<int> listToppings;
  final List<int> listOptions;

  CartModel(
      {
       required this.productId,
       required this.quantity,
      required this.spicy,
      required this.listToppings,
      required this.listOptions
      }
      );
        Map<String,dynamic> toJson()
        {
         Map<String,dynamic> data = {
            "product_id" : productId,
            "quantity" : quantity,
            "spicy" : spicy,
            "toppings" : listToppings,
            "side_options" : listOptions
          };
          return data;
        }

}
class ListCardItems
{
  final List<CartModel> items;

  ListCardItems({required this.items});
   Map<String,dynamic> toJson()
  {
    return {
      "items" : items.map((e) => e.toJson()).toList()
    };
  }
}