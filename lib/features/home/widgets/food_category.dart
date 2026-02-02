import 'package:flutter/material.dart';
import 'package:hungry/core/constants/api_colors.dart';
import 'package:hungry/shared/custom_text.dart';

class FoodCategory extends StatefulWidget {
  FoodCategory({
    super.key,
    required this.categories,
    required this.selectedIndex,
  });
  final List<String> categories;
  late int selectedIndex;

  @override
  State<FoodCategory> createState() => _FoodCategoryState();
}

class _FoodCategoryState extends State<FoodCategory> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(widget.categories.length, (index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                widget.selectedIndex = index;
              });
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              margin: EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                color: widget.selectedIndex == index
                    ? AppColors.primary
                    : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(25),
              ),
              child: CustomText(
                text: widget.categories[index],
                size: 16,
                color: widget.selectedIndex == index
                    ? Colors.white
                    : Colors.grey.shade600,
                weight: FontWeight.w600,
              ),
            ),
          );
        }),
      ),
    );
  }
}
