import 'package:breethe/core/app_assets.dart';
import 'package:breethe/core/app_colors.dart';
import 'package:breethe/presentation/features/auth/screens/OTP_screen.dart';
import 'package:breethe/presentation/features/auth/screens/signUp_screen.dart';
import 'package:breethe/presentation/features/auth/widgets/auth_button.dart';
import 'package:breethe/presentation/features/auth/widgets/auth_textField.dart';
import 'package:breethe/presentation/features/auth/widgets/signIn_container.dart';
import 'package:flutter/material.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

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
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 33),
                decoration: BoxDecoration(
                  gradient: AppColors.continer_Color,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.gray, width: 1),
                ),
                width: double.infinity,
                height: 310,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 33),
                    Text(
                      'Forget Password',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Enter your email to reset your password',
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
                        "Email",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w300,
                          color: Colors.white.withValues(alpha: 0.50),
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    AuthTextfield(),
                    SizedBox(height: 24),

                    SizedBox(height: 24),
                    AuthButton(text: "Send OTP", onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => OTPEnterScreen()),
                          );
                    }),
                    SizedBox(height: 15),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
