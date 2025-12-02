import 'package:flutter/material.dart';
import 'package:necator_supermarket/util/App_colors.dart';

class customtextfield extends StatelessWidget {
  final String labeltext;
  final bool obscureText;
  final TextInputType? keyboardType;
  const customtextfield({
    super.key,

    this.keyboardType,
    required this.obscureText,
    required this.labeltext,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: obscureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.secondarycolor),
        ),
        label: Text(labeltext, style: TextStyle(fontWeight: FontWeight.w600)),
        border: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.secondarycolor),
        ),
      ),
    );
  }
}
