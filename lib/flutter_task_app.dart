import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task_heba_khalifa/core/routing/app_router.dart';
import 'package:flutter_task_heba_khalifa/core/routing/router.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/data/repo/categories_repository.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/presentation/cubit/categories_cubit.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/presentation/cubit/products_cubit.dart';

class FlutterTaskApp extends StatelessWidget {
  const FlutterTaskApp({super.key, required this.appRouter});

  final AppRouter appRouter;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(374, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) => ProductsCubit()..loadProducts()),
            BlocProvider(
              create:
                  (_) => CategoryCubit(CategoryRepositoryImpl())..loadCategories(),
            ),
          ],
          child: MaterialApp(
            initialRoute: Routes.mainLayout,
            debugShowCheckedModeBanner: false,
            onGenerateRoute: appRouter.generateRoute,
            theme: ThemeData(scaffoldBackgroundColor: Colors.white),
            builder: (context, child) {
              return Directionality(
                textDirection: TextDirection.rtl,
                child: child!,
              );
            },
          ),
        );
      },
    );
  }
}
