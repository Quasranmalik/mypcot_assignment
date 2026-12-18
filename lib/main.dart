import 'package:flutter/material.dart';
import 'package:mypcot_assignment/routing/router.dart';
import 'package:mypcot_assignment/ui/core/themes/colors.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: ThemeData(fontFamily: 'Roboto', textTheme: TextTheme(bodyMedium: TextStyle(color:AppColors.textPrimary))),
      routerConfig: router,
    );
  }
}
