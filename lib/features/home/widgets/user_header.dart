import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/api_colors.dart';
import 'package:hungry/shared/custom_text.dart';

class UserHeader extends StatelessWidget {
  const UserHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset(
              'assets/logo/logo.svg',

              color: AppColors.primary,
              height: 35,
            ),
            Gap(5),
            CustomText(
              text: 'Hello, Rich Sonic',
              size: 18,
              weight: FontWeight.w600,
              color: Colors.grey.shade500,
            ),
          ],
        ),

        const Spacer(),
        CircleAvatar(
          backgroundColor: AppColors.primary,
          radius: 35,
          child: Icon(Icons.person, size: 30, color: Colors.white),
        ),
      ],
    );
  }
}
