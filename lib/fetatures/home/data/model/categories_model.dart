class CategoryModel {
  final int? id;
  final String title;
  final String imageUrl;

  CategoryModel({this.id, required this.title, required this.imageUrl});

 factory CategoryModel.fromMap(Map<String, dynamic> map) {
  return CategoryModel(
    id: map['id'] as int?,
    title: map['title']?.toString() ?? '',
    imageUrl: map['imageUrl']?.toString() ?? '',
  );
}


  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'imageUrl': imageUrl,
    };
  }
}
