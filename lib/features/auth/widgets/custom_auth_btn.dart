import 'package:flutter/material.dart';
import 'package:hungry/core/constants/api_colors.dart';
import 'package:hungry/shared/custom_text.dart';

class CustomAuthBtn extends StatelessWidget {
  const CustomAuthBtn({super.key, required this.text, this.onTap});
  final void Function()? onTap;
  final String text;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
        ),
        alignment: Alignment.center,
        height: 55,

        width: double.infinity,
        child: CustomText(
          text: text,
          color: AppColors.primary,
          weight: FontWeight.w700,
          size: 15,
        ),
      ),
    );
  }
}
