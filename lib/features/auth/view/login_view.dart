import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hungry/core/constants/api_colors.dart';
import 'package:gap/gap.dart';
import 'package:hungry/features/auth/widgets/custom_auth_btn.dart';
import 'package:hungry/shared/custom_text.dart';
import 'package:hungry/shared/custom_textfield.dart';

class LoginView extends StatelessWidget {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController controllerEmail;
  final TextEditingController controllerPass;

  LoginView({super.key})
    : controllerEmail = TextEditingController(),
      controllerPass = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: Center(
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Gap(100),
                  SvgPicture.asset('assets/logo/logo.svg'),
                  Gap(10),

                  CustomText(
                    text: "Welcome back, Discover the fast food",
                    size: 13,
                    color: Colors.white,
                    weight: FontWeight.w400,
                  ),
                  Gap(70),
                  CustomTextField(
                    hint: "Email Address",
                    controller: controllerEmail,
                    isPass: false,
                  ),
                  Gap(20),
                  CustomTextField(
                    hint: "Password",
                    controller: controllerPass,
                    isPass: true,
                  ),
                  Gap(30),
                  CustomAuthBtn(
                    text: "Login",
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        print("Sucess");
                      }
                    },
                  ),

                  Gap(20),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      minimumSize: Size(double.infinity, 55),
                      foregroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        print("Sucess");
                      }
                    },
                    child: CustomText(
                      text: "Login",
                      color: AppColors.primary,
                      weight: FontWeight.w700,
                      size: 15,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
