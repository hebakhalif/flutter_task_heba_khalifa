import 'package:flutter/material.dart';
import 'package:flutter_task_heba_khalifa/core/routing/router.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/presentation/screens/filtering_screen.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/presentation/screens/home_screen.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/presentation/screens/main_view_screen.dart';
import 'package:flutter_task_heba_khalifa/fetatures/home/presentation/screens/offer_page.dart';

class AppRouter {
  Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.homeScreen:
        return MaterialPageRoute(builder: (_) => HomeScreen());

       case Routes.mainLayout:
        return MaterialPageRoute(builder: (_) => MainLayout());
    
     case Routes.offersPage:
       return MaterialPageRoute(builder: (_) => OffersPage());
       case Routes.filteringScreen:
       return MaterialPageRoute(builder: (_) => FilteringScreen());
       
      default:
        return MaterialPageRoute(
          builder:
              (_) => Scaffold(body: Center(child: Text('Page not found!'))),
        );
    }
  }
}
