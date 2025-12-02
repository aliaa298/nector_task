import 'package:flutter/material.dart';
import 'package:necator_supermarket/util/App_colors.dart';

class Card_widget extends StatelessWidget {
  final String image;
  final String name;
  final String weight;
  const Card_widget({
    super.key,
    required this.image,
    required this.name,
    required this.weight,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,

      height: 249,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color.fromARGB(255, 214, 208, 208)),
      ),

      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Image.asset(image, fit: BoxFit.contain),
            SizedBox(height: 10),
            Text('$name', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('$weight', style: TextStyle(color: AppColors.cardcolor)),

            Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('\$ 4.99'),
                  IconButton(
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.primarycolor,
                      minimumSize: Size(10, 10),
                      shape: ContinuousRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(30),
                      ),
                    ),
                    onPressed: () {},
                    icon: Icon(Icons.add, color: Colors.white),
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
