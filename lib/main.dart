import 'package:flutter/material.dart';
import 'package:padhai/core/theme/law_app_theme.dart';
import 'package:padhai/views/splash_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LawStudy',
      theme: LawAppTheme.lightTheme,
      home: const SplashView(),
    );
  }
}
