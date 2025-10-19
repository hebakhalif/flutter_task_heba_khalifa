import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task_heba_khalifa/core/routing/router.dart';
import 'package:flutter_task_heba_khalifa/core/themes/app_text_styles.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/presentation/cubit/categories_cubit.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/presentation/cubit/categories_state.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/presentation/cubit/products_cubit.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/presentation/widget/categories_tap.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/presentation/widget/product_card.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/presentation/widget/product_category_card.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/presentation/widget/view_row.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        child: SafeArea(
          child: Column(
            children: [
              SizedBox(height: 10.h),

              Row(
                children: [
                  Text("أستكشف العروض", style: AppTextStyles.body),
                  const Spacer(),
                  Text("الكل", style: AppTextStyles.body),
                  IconButton(
                    onPressed: () {
                      Navigator.pushNamed(context, Routes.filteringScreen);
                    },
                    icon: const Icon(Icons.arrow_forward),
                  ),
                ],
              ),

              CategoriesTap(),

              SizedBox(height: 10.h),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    BlocBuilder<CategoryCubit, CategoryState>(
                      builder: (context, state) {
                        if (state is CategoryLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        } else if (state is CategoryLoaded) {
                          final categories = state.categories;

                          return Row(
                            children:
                                categories.map((category) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0,
                                    ),

                                    child: ProductCategoryCard(
                                      imageUrl: category.imageUrl,
                                      title: category.title,

                                      onTap: () {},
                                    ),
                                  );
                                }).toList(),
                          );
                        } else if (state is CategoryError) {
                          return Text('Error: ${state.message}');
                        } else {
                          return const SizedBox();
                        }
                      },
                    ),
                  ],
                ),
              ),

              ViewRow(),
              SizedBox(height: 6.h),

              Expanded(
                child: BlocBuilder<ProductsCubit, ProductsState>(
                  builder: (context, state) {
                    if (state is ProductsLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is ProductsLoaded) {
                      return GridView.builder(
                        itemCount: state.products.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 20,
                              mainAxisSpacing: 5,
                              childAspectRatio: 0.50,
                            ),
                        itemBuilder: (context, index) {
                          final product = state.products[index];
                          //  print('IMAGE URL: ${product.imageUrl}');
                          return ProductCard(
                            imageUrl: product.imageUrl,
                            title: product.title,
                            currentPrice: product.currentPrice.toString(),
                            oldPrice: product.oldPrice.toString(),
                            soldCount: product.soldCount,
                            onTap: () {},
                            onCartTap: () {},
                            onFavoriteTap: () {},
                          );
                        },
                      );
                    } else if (state is ProductsError) {
                      return Center(child: Text('حدث خطأ: ${state.message}'));
                    } else {
                      return const Center(child: Text('لا توجد منتجات حالياً'));
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
