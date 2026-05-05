import 'package:flutter/material.dart';
import 'package:reverse/style/app_color.dart';
import 'package:reverse/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      color: AppColors.placeholdertextfield,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.white,
        dialogBackgroundColor: AppColors.white,
        drawerTheme: const DrawerThemeData(backgroundColor: AppColors.white),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
