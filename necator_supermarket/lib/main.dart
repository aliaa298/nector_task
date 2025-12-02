import 'package:flutter/material.dart';
import 'package:necator_supermarket/pages/Signup_screan.dart';
import 'package:necator_supermarket/pages/home_screan.dart';
import 'package:necator_supermarket/pages/onbording_screan.dart';
import 'package:necator_supermarket/pages/splash_screan.dart';
import 'package:necator_supermarket/util/App_colors.dart';
import 'package:necator_supermarket/pages/login_screan.dart';
import 'package:necator_supermarket/widgets/card_widget.dart';
import 'package:necator_supermarket/widgets/customtextfield.dart';
import 'package:necator_supermarket/widgets/elevatedbutton.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SplashScrean());
  }
}
