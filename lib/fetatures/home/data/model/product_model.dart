class ProductModel {
  final int? id;
  final String title;
  final String imageUrl;
  final String currentPrice;
  final String oldPrice;
  final String soldCount;

  ProductModel({
    this.id,
    required this.title,
    required this.imageUrl,
    required this.currentPrice,
    required this.oldPrice,
    required this.soldCount,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'imageUrl': imageUrl,
      'currentPrice': currentPrice,
      'oldPrice': oldPrice,
      'soldCount': soldCount,
    };
  }


factory ProductModel.fromMap(Map<String, dynamic> map) {
  return ProductModel(
    id: map['id'] as int?,
    imageUrl: map['imageUrl'] ?? '',
    title: map['title'] ?? '',
    currentPrice: map['currentPrice'].toString(),
    oldPrice: map['oldPrice'].toString(),
    soldCount: map['soldCount'].toString(),
  );
}
}
