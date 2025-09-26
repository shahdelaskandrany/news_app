import 'dart:async';

import 'package:flutter/material.dart';
import 'package:news_app/core/routes/Page_Routes_Name.dart';
import 'package:news_app/core/routes/app_routes.dart';
import 'package:news_app/modules/splash_screen.dart';

Future<void> main() async {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateRoute:AppRoutes.onGenerateRoute,
      debugShowCheckedModeBanner: false,
      initialRoute: PageRoutesName.splash,
      theme:ThemeData.light() ,
      routes: {
        PageRoutesName.splash: (context) => const SplashScreen(),
      },
    );
  }
}
