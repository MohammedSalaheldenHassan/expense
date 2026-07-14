import 'package:expense/view/home_page.dart';
import 'package:flutter/material.dart';
import 'utils/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Expense Tracker",
      theme: AppTheme.lightTheme,
      home: HomePage(),
    );
  }
}
