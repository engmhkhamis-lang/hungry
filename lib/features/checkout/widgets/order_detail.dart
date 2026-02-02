import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/shared/custom_text.dart';

class OrderDetailWidget extends StatelessWidget {
  const OrderDetailWidget({
    super.key,
    required this.order,
    required this.taxes,
    required this.delivery,
    required this.total,
  });

  final String order, taxes, delivery, total;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        checkoutWidget('Order', order, false, false),
        Gap(10),
        checkoutWidget('Taxes', taxes, false, false),
        Gap(10),
        checkoutWidget('Delivery', delivery, false, false),
        Gap(10),
        Divider(),
        Gap(10),
        checkoutWidget('Total', total, true, false),
        checkoutWidget('Estimated Delivery Time', '32 min', true, true),
      ],
    );
  }
}

Widget checkoutWidget(String title, String price, bool isBold, bool isSmall) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      CustomText(
        text: title,
        size: isSmall ? 10 : 15,
        weight: isBold ? FontWeight.bold : FontWeight.w400,
        color: isBold ? Colors.black : Colors.grey.shade500,
      ),
      CustomText(
        text: price,
        size: isSmall ? 10 : 15,
        weight: isBold ? FontWeight.bold : FontWeight.w400,
        color: isBold ? Colors.black : Colors.grey.shade500,
      ),
    ],
  );
}
