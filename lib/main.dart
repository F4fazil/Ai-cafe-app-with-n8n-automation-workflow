import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:demo_caffe/app/cafe_app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const CafeApp());
}
