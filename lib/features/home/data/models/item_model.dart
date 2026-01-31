class ItemModel
{
  final String imageAsset;
  final String title;
  final String subTitle;
  final String? evaluate;

  const ItemModel(
      {
   required this.imageAsset,
    required this.title,
    required this.subTitle,
     this.evaluate
      }
      );
  factory ItemModel.fromJson(json)
  {
    return ItemModel(imageAsset: json['image'],
        title: json['title'],
        subTitle: json['description']);
  }
}