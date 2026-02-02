import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/features/product/widgets/spicy_slider.dart';
import 'package:hungry/features/product/widgets/topping_card.dart';
import 'package:hungry/shared/custom_button.dart';
import 'package:hungry/shared/custom_text.dart';

class ProductDetailView extends StatefulWidget {
  const ProductDetailView({super.key});

  @override
  State<ProductDetailView> createState() => _ProductDetailViewState();
}

class _ProductDetailViewState extends State<ProductDetailView> {
  double _spicyValue = 0.3;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SpicySlider(
                spicyValue: _spicyValue,
                onChanged: (v) {
                  _spicyValue = v;
                  setState(() {});
                },
              ),
              Gap(40),
              CustomText(text: "Toppings", size: 20),
              Gap(70),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                child: Row(
                  children: List.generate(4, (index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ToppingCard(
                        imageUrl: 'assets/test/tomato.png',
                        onTap: () {
                          print("Tomato added");
                        },
                      ),
                    );
                  }),
                ),
              ),
              Gap(20),
              CustomText(text: "Side Options", size: 20),
              Gap(70),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                child: Row(
                  children: List.generate(4, (index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ToppingCard(
                        imageUrl: 'assets/test/tomato.png',
                        onTap: () {
                          print("Tomato added");
                        },
                      ),
                    );
                  }),
                ),
              ),
              Gap(20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(text: "Total Price", size: 16),
                      Gap(5),
                      CustomText(
                        text: "\$18.99",
                        size: 24,
                        weight: FontWeight.bold,
                      ),
                    ],
                  ),
                  CustomButton(
                    text: "Add To Cart",
                    onTap: () {
                      print("Add to cart");
                    },
                  ),
                ],
              ),
              Gap(100),
            ],
          ),
        ),
      ),
    );
  }
}
