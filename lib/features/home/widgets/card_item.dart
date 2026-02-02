import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hungry/core/constants/api_colors.dart';
import 'package:hungry/shared/custom_text.dart';

class CardItem extends StatelessWidget {
  const CardItem({
    super.key,
    required this.img,
    required this.text,
    required this.desc,
    required this.rate,
  });
  final String img, text, desc, rate;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(img, width: 180),
            CustomText(text: text, size: 18, weight: FontWeight.bold),
            CustomText(text: desc, size: 16),
            Row(
              children: [
                CustomText(
                  text: '⭐ $rate',
                  size: 18,
                  weight: FontWeight.w600,
                  color: AppColors.primary,
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    CupertinoIcons.heart_fill,
                    color: AppColors.primary,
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
