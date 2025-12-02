import 'package:flutter/material.dart';
import 'package:necator_supermarket/pages/Signup_screan.dart';
import 'package:necator_supermarket/pages/home_screan.dart';
import 'package:necator_supermarket/pages/onbording_screan.dart';
import 'package:necator_supermarket/util/App_colors.dart';
import 'package:necator_supermarket/widgets/customtextfield.dart';
import 'package:necator_supermarket/widgets/elevatedbutton.dart';

class LoginScrean extends StatelessWidget {
  const LoginScrean({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.only(top: 50),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: AlignmentGeometry.center,
              child: Image.asset('assets/images/carrotorange.png'),
            ),

            SizedBox(height: 70),

            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text(
                'Loging',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text(
                'Enter your emails and passwords',
                style: TextStyle(
                  color: AppColors.secondarycolor,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: customtextfield(
                labeltext: 'Email',
                keyboardType: TextInputType.emailAddress,
                obscureText: false,
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: customtextfield(
                labeltext: 'Password',
                keyboardType: TextInputType.text,
                obscureText: true,
              ),
            ),
            SizedBox(height: 10),
            InkWell(
              onTap: () {},
              child: Align(
                alignment: AlignmentGeometry.bottomRight,
                child: Text(
                  'Forget Password ?',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                ),
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: MaterialButton(
                padding: EdgeInsets.symmetric(vertical: 25, horizontal: 150),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Home_screan()),
                  );
                },
                child: Text('Log In', style: TextStyle(color: Colors.white)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                color: AppColors.primarycolor,
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Dontnot have an account?',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),

                  SizedBox(width: 10),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignupScrean()),
                      );
                    },
                    child: Text(
                      'Sign up',
                      style: TextStyle(
                        color: AppColors.primarycolor,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
