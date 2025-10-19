import 'package:flutter_task_heba_khalifa/core/database/app_database.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/data/model/categories_model.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/logic/repo/categories_repo.dart';

class CategoryRepositoryImpl implements CategoriesRepository {
  @override
  Future<List<CategoryModel>> getCategories() async {
    final db = await AppDatabase.database;
    final result = await db.query('categories');
    return result.map((e) => CategoryModel.fromMap(e)).toList();
  }
}
