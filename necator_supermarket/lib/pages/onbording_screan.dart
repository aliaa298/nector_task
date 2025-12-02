import 'package:flutter/material.dart';
import 'package:necator_supermarket/pages/login_screan.dart';
import 'package:necator_supermarket/util/App_colors.dart';

import 'package:necator_supermarket/widgets/elevatedbutton.dart';

class OnbordingScrean extends StatelessWidget {
  const OnbordingScrean({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset('assets/images/boy.png'),

          Padding(
            padding: const EdgeInsets.only(top: 300.0),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Image.asset('assets/images/carrot.png'),
                  Text(
                    textAlign: TextAlign.center,

                    'Welcome \n to our store',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 45,

                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Get your groceries in as fast as one hour',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,

                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 40),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScrean()),
                      );
                    },
                    child: Text(
                      'Get Started',
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primarycolor,
                      minimumSize: Size(350, 65),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
