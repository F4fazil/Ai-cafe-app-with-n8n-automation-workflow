import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:demo_caffe/core/config/cafe_config.dart';
import 'package:demo_caffe/core/theme/app_theme.dart';
import 'package:demo_caffe/features/cart/view_models/cart_view_model.dart';
import 'package:demo_caffe/features/onboarding/views/onboarding_screen.dart';

class CafeApp extends StatelessWidget {
  const CafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CartViewModel(),
      child: MaterialApp(
        title: CafeConfig.cafeName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const OnboardingScreen(),
      ),
    );
  }
}
