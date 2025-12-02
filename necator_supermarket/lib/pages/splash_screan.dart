import 'package:flutter/material.dart';
import 'package:necator_supermarket/pages/login_screan.dart';
import 'package:necator_supermarket/pages/onbording_screan.dart';
import 'package:necator_supermarket/util/App_colors.dart';

class SplashScrean extends StatefulWidget {
  const SplashScrean({super.key});

  @override
  State<SplashScrean> createState() => SplashScreanstate();
}

class SplashScreanstate extends State<SplashScrean> {
  @override
  void initState() {
    super.initState();
    print("Splash Started");
    Future.delayed(Duration(seconds: 3), () {
      print("Going To Login");
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => OnbordingScrean()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primarycolor,
      body: Center(
        child: Row(
          spacing: 10,
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/carrot.png'),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'necator ',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 40,
                  ),
                ),
                Text(
                  'online  groceriet',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
