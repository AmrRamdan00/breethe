import 'package:breethe/core/app_colors.dart';
import 'package:breethe/presentation/features/auth/screens/forget_password_screen.dart';
import 'package:breethe/presentation/features/auth/screens/signUp_screen.dart';
import 'package:breethe/presentation/features/auth/widgets/auth_button.dart';
import 'package:breethe/presentation/features/auth/widgets/auth_textField.dart';
import 'package:breethe/presentation/features/home/home_screen.dart';
import 'package:flutter/material.dart';

class SigninContainer extends StatelessWidget {
  const SigninContainer({super.key});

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
      height: 445,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 33),
          Text(
            'Welcome Back',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Sign in to continue your focus journey',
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
            isPassword: true,
            showPasswordToggle: true,
            hintText: "Enter your password",
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ForgetPasswordScreen()),
                );
              },
              child: Text(
                "Forgot Password?",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  decoration: TextDecoration.underline,
                  color: AppColors.hyperBlue,
              ),
            ),
            )
          ),
          SizedBox(height: 24),
          AuthButton(text: "Sign In", onPressed: () {
            Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                  );
          }),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Don't have an account? ",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w300,
                  color: Colors.white.withValues(alpha: 0.50),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SignUpScreen()),
                  );
                },
                child: Text(
                  "Sign Up",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    decoration: TextDecoration.underline,
                    color: AppColors.hyperBlue,
                  ),
                ),
              )
            ],
          )

        ],
      ),
    );
  }
}
