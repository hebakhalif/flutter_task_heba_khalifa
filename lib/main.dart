import 'package:flutter/material.dart';
import 'package:flutter_task_heba_khalifa/core/routing/app_router.dart';
import 'package:flutter_task_heba_khalifa/flutter_task_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final AppRouter appRouter = AppRouter();
  runApp(FlutterTaskApp(appRouter: appRouter));
}
