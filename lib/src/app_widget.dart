import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

import 'models/styles.dart';

class AppWidget extends StatelessWidget {
  const AppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      color: groundColor,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: headerColor,
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: groundColor,
        fontFamily: 'Roboto',
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF6F9F8),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      debugShowCheckedModeBanner: false,
      routerConfig: Modular.routerConfig,
    );
  }
}
