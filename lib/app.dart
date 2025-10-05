import 'package:flutter/material.dart';
import 'package:kitchenoperations/screens/home_screen.dart';
import 'package:kitchenoperations/theme/theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kitchen Operations',
      debugShowCheckedModeBanner: false,
      theme: Themes.defaultTheme,
      home: const HomeScreen(title: 'Kitchen Operations'),
    );
  }
}
