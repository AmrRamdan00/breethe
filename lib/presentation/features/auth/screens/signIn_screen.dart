import 'package:breethe/core/app_assets.dart';
import 'package:breethe/core/app_colors.dart';
import 'package:breethe/presentation/features/auth/widgets/signIn_container.dart';
import 'package:flutter/material.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(gradient: AppColors.background),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 23, vertical: 49),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(AppAssets.logo, height: 116, width: 116),
              SizedBox(height: 40),
              SigninContainer(),
              ],
          ),
        ),
      ),
    );
  }
}
