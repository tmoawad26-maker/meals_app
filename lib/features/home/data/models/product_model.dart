class ProductModel
{
  final int id;
  final String productName;
  final String desc;
  final String image;
  final String rate;
  final String price;

  ProductModel(
      {
        required this.id,
        required this.productName,
        required this.desc,
        required this.image,
        required this.rate,
      required this.price
      });
  factory ProductModel.fromJson( json)
  {
    return ProductModel(id: json['id'],
        productName: json['name'],
        desc: json['description'],
        image: json['image'],
        rate: json['rating'],
        price: json['price']
    );
  }
}