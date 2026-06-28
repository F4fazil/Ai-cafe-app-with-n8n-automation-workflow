import 'package:flutter/material.dart';
import 'package:demo_caffe/core/config/cafe_config.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      primaryColor: CafeConfig.primaryColor,
      colorScheme: ColorScheme.fromSeed(
        seedColor: CafeConfig.primaryColor,
        primary: CafeConfig.primaryColor,
      ),
      scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      appBarTheme: const AppBarTheme(
        backgroundColor: CafeConfig.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: CupertinoPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }
}
