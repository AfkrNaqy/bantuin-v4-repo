class ProductModel {
  final String? productId;
  final String name;
  final String description;
  final String category;
  final String photo;
  final String reward;
  final int notesQty;
  final int price;

  ProductModel({
    this.productId,
    required this.name,
    required this.description,
    required this.category,
    required this.photo,
    required this.reward,
    required this.notesQty,
    required this.price,
  });

  factory ProductModel.fromJson(String id, Map<String, dynamic> json) =>
      ProductModel(
        productId: id,
        name: json['name'],
        description: json['description'],
        category: json['category'],
        photo: json['photo'] ??
            'https://cdn.pixabay.com/photo/2020/06/21/05/59/lady-5323329_1280.png',
        reward: json['reward'],
        notesQty: json['notes_qty'],
        price: json['price'],
      );
}
