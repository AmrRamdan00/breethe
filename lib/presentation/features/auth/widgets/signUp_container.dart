import 'package:breethe/core/app_assets.dart';
import 'package:breethe/core/app_colors.dart';
import 'package:breethe/presentation/features/auth/screens/signUp_screen.dart';
import 'package:breethe/presentation/features/auth/widgets/auth_button.dart';
import 'package:breethe/presentation/features/auth/widgets/auth_textField.dart';
import 'package:breethe/presentation/features/home/home_screen.dart';
import 'package:breethe/presentation/widgets/app_button.dart';
import 'package:flutter/material.dart';

class SignupContainer extends StatelessWidget {
  const SignupContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 33),
      decoration: BoxDecoration(
        gradient: AppColors.continer_Color,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.gray, width: 1),
      ),
      width: double.infinity,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 33),
          Text(
            'Create Account',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Start your focus journey',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w300,
              color: Colors.white.withValues(alpha: 0.50),
            ),
          ),
          SizedBox(height: 24),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Name",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w300,
                color: Colors.white.withValues(alpha: 0.50),
              ),
            ),
          ),
          SizedBox(height: 8),
          AuthTextfield(hintText: "Enter your name"),
          SizedBox(height: 24),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Email",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w300,
                color: Colors.white.withValues(alpha: 0.50),
              ),
            ),
          ),
          SizedBox(height: 8),
          AuthTextfield(hintText: "Enter your email"),

          SizedBox(height: 24),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Password",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w300,
                color: Colors.white.withValues(alpha: 0.50),
              ),
            ),
          ),
          SizedBox(height: 8),
          AuthTextfield(
            hintText: "Enter your password",
            isPassword: true,
            obscureInitially: true,
          ),
          SizedBox(height: 24),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Confirm Password",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w300,
                color: Colors.white.withValues(alpha: 0.50),
              ),
            ),
          ),
          SizedBox(height: 8),
          AuthTextfield(
            hintText: "Confirm your password",
            isPassword: true,
            obscureInitially: true,
          ),
          SizedBox(height: 16),
          AuthButton(text: "Sign Up", onPressed: () {
            Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                  );
          }),

          SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: Divider(
                  color: Colors.white.withValues(alpha: 0.15),
                  thickness: 1,
                  height: 1,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  'or',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w300,
                    color: Colors.white.withValues(alpha: 0.50),
                  ),
                ),
              ),
              Expanded(
                child: Divider(
                  color: Colors.white.withValues(alpha: 0.15),
                  thickness: 1,
                  height: 1,
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          AppButton(
            text: "Continue with Google",
            onPressed: () {},
            iconPath: AppAssets.googleIcon,
          ),
          SizedBox(height: 12),
          AppButton(
            text: "Continue with Facebook",
            onPressed: () {},
            iconPath: AppAssets.facebookIcon,
          ),
          SizedBox(height: 24),
        ],
      ),
    );
  }
}
