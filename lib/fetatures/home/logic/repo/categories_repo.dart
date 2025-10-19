import 'package:flutter_task_heba_khalifa/fetatures/home/data/model/categories_model.dart';

abstract class CategoriesRepository {
  Future<List<CategoryModel>> getCategories();
}