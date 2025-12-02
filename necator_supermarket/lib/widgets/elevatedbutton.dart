import 'package:flutter/material.dart';
import 'package:necator_supermarket/util/App_colors.dart';

class elevatedbutton extends StatelessWidget {
  final String databutton;
  const elevatedbutton({super.key, required this.databutton});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      child: Text(databutton, style: TextStyle(color: Colors.white)),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primarycolor,
        minimumSize: Size(350, 65),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10),
        ),
      ),
    );
  }
}
