import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/api_colors.dart';
import 'package:hungry/features/auth/widgets/custom_auth_btn.dart';
import 'package:hungry/shared/custom_textfield.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Gap(100),
                  SvgPicture.asset('assets/logo/logo.svg'),
                  Gap(60),
                  CustomTextField(hint: "Name", controller: nameController),
                  Gap(15),
                  CustomTextField(
                    hint: "Email Address",
                    controller: emailController,
                    isPass: false,
                  ),
                  Gap(15),
                  CustomTextField(
                    hint: "Password",
                    controller: passController,
                    isPass: true,
                  ),
                  Gap(15),
                  CustomTextField(
                    hint: "Confirm Password",
                    controller: confirmPassController,
                    isPass: true,
                  ),
                  Gap(30),
                  CustomAuthBtn(
                    text: "Sign up",
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        print("Sucess");
                      }
                    },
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
