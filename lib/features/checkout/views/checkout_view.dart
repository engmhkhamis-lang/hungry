import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/api_colors.dart';
import 'package:hungry/features/checkout/widgets/order_detail.dart';
import 'package:hungry/features/checkout/widgets/success_dialog.dart';
import 'package:hungry/shared/custom_button.dart';
import 'package:hungry/shared/custom_text.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({super.key});

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  String paymentMethod = 'Cash';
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: 'Order Summary',
                size: 22,
                weight: FontWeight.bold,
              ),
              Gap(20),
              OrderDetailWidget(
                order: '18.32 \$',
                taxes: '3.5 \$',
                delivery: '4.00 \$',
                total: '25.82 \$',
              ),
              Gap(80),
              CustomText(
                text: 'Payment Method',
                size: 22,
                weight: FontWeight.bold,
              ),
              Gap(10),

              ListTile(
                onTap: () => setState(() => paymentMethod = 'Cash'),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                tileColor: Color(0xFF3C2F2F),
                contentPadding: EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 15,
                ),
                leading: const Icon(
                  Icons.credit_card,
                  color: AppColors.primary,
                ),
                title: CustomText(
                  text: 'Cash on Delivery',
                  size: 15,
                  weight: FontWeight.w500,
                  color: Colors.white,
                ),
                trailing: Radio<String>(
                  activeColor: Colors.white,
                  value: 'Cash',
                  groupValue: paymentMethod,
                  onChanged: (value) => setState(() => paymentMethod = value!),
                ),
              ),

              Gap(10),

              ListTile(
                onTap: () => setState(() => paymentMethod = 'Card'),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                tileColor: Colors.blue[900],
                contentPadding: EdgeInsets.symmetric(
                  vertical: 2,
                  horizontal: 15,
                ),
                leading: Image.asset('assets/icons/visa.webp', width: 50),
                title: CustomText(text: 'DEpit Card', color: Colors.white),
                subtitle: CustomText(
                  text: '**** **** **** 1234',
                  color: Colors.white,
                ),
                trailing: Radio<String>(
                  activeColor: Colors.white,

                  value: 'Card',
                  groupValue: paymentMethod,
                  onChanged: (value) => setState(() => paymentMethod = value!),
                ),
              ),
              Gap(5),
              Row(
                children: [
                  Checkbox(
                    activeColor: Colors.red,
                    value: true,
                    onChanged: (v) {},
                  ),
                  CustomText(text: 'Save this card for future payments'),
                ],
              ),
            ],
          ),
        ),
      ),

      bottomSheet: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade800,
              blurRadius: 15,
              offset: Offset(0, 0), // changes position of shadow
            ),
          ],
        ),

        padding: EdgeInsets.symmetric(horizontal: 25, vertical: 20),
        height: 120,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(text: "Total Price", size: 16),
                Gap(5),
                CustomText(text: "\$18.99", size: 24, weight: FontWeight.bold),
              ],
            ),
            CustomButton(
              text: "Pay now",
              onTap: () {
                showDialog(
                  context: context,
                  builder: (ctx) {
                    return Dialog(
                      // backgroundColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width * 0.7,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 60,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CircleAvatar(
                                radius: 40,
                                backgroundColor: AppColors.primary,
                                child: Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 50,
                                ),
                              ),
                              Gap(15),
                              CustomText(
                                text: 'Success!',
                                size: 20,
                                weight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                              Gap(5),
                              CustomText(
                                text:
                                    '''Your payment was successful.\nA receipt for this purchase has \nbeen sent to your email.''',
                                size: 11,
                                color: Colors.grey[600],
                              ),
                              Gap(10),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * .5,
                                child: CustomButton(
                                  text: 'Close',
                                  onTap: () {
                                    Navigator.of(context).pop();
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
