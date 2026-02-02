import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/api_colors.dart';
import 'package:hungry/shared/custom_text.dart';

class SpicySlider extends StatelessWidget {
  const SpicySlider({
    super.key,
    required this.spicyValue,
    required this.onChanged,
  });
  final double spicyValue;
  final void Function(double)? onChanged;
  //final ValueChanged<double> onChanged;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset('assets/detail/sandwitch_detail.png', height: 250),
        Spacer(),
        Column(
          //crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text:
                  'Customize Your Burger\nto Your Tastes. Ultimate\n Experience',
            ),
            Gap(10),
            CustomText(text: 'Spacer'),

            Slider(
              min: 0,
              max: 1,
              value: spicyValue,
              onChanged: onChanged,
              activeColor: AppColors.primary,
            ),
            Row(
              children: [
                CustomText(text: '🥶'),
                Gap(100),
                CustomText(text: '🌶️'),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
