import 'package:breethe/core/app_assets.dart';
import 'package:breethe/core/app_colors.dart';
import 'package:breethe/presentation/features/auth/widgets/signUp_container.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.background),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 23, vertical: 49),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: Icon(
                          Icons.arrow_back_outlined,
                          color: Colors.white,
                        ),
                      ),
                      Image.asset(AppAssets.logo, height: 116, width: 116),
                      SizedBox(width: 35),
                    ],
                  ),
                  SizedBox(height: 40),
                  SignupContainer(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
