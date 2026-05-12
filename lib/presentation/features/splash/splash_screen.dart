import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:breethe/core/app_assets.dart';
import 'package:breethe/core/app_colors.dart';
import 'package:breethe/presentation/features/auth/screens/signIn_screen.dart';
import 'package:breethe/presentation/features/home/home_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: AppColors.background
      ),
      child: AnimatedSplashScreen(
        splash: Image.asset(AppAssets.logo),
        nextScreen: const SignInScreen(),
        splashTransition: SplashTransition.fadeTransition,
        backgroundColor: Colors.transparent,
        splashIconSize: 300,
      ),
    );
  }
}