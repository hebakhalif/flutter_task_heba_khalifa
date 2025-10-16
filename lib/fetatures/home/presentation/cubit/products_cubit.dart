import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_task_heba_khalifa/core/database/app_database.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/data/model/product_model.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit() : super(ProductsInitial());

  Future<void> loadProducts() async {
    emit(ProductsLoading());
     await Future.delayed(const Duration(seconds: 2));
    try {
      final products = await AppDatabase.getProducts();
      emit(ProductsLoaded(products));
    } catch (e) {
      emit(ProductsError('فشل في تحميل المنتجات: $e'));
    }
  }
}
