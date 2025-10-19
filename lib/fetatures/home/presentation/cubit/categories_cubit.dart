// category_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/data/repo/categories_repository.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/presentation/cubit/categories_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  final CategoryRepositoryImpl repository;

  CategoryCubit(this.repository) : super(CategoryInitial());

  Future<void> loadCategories() async {
    try {
      emit(CategoryLoading());
      await Future.delayed(const Duration(seconds: 4));

      final categories = await repository.getCategories();
      emit(CategoryLoaded(categories));
    } catch (e) {
      emit(CategoryError(e.toString()));
    }
  }
}
