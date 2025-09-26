
import 'package:flutter/material.dart';
import 'package:news_app/modules/search/search_screen.dart';
import 'package:news_app/modules/splash_screen.dart';

import '../../modules/home/view/home_view.dart';
import 'Page_Routes_Name.dart';

abstract class AppRoutes {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case PageRoutesName.splash:
        return MaterialPageRoute(
          builder: (_) => SplashScreen(),
          settings: settings,
        );
      case PageRoutesName.home:
        return MaterialPageRoute(
          builder: (_) => HomeView(),
          settings: settings,
        );
      case PageRoutesName.search:
        return MaterialPageRoute(
          builder: (_) => SearchScreen(),
          settings: settings,
        );


      default:
        return MaterialPageRoute(builder: (_) => SplashScreen());
    }
  }
}