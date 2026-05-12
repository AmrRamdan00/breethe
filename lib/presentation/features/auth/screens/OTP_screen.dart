import 'package:breethe/core/app_assets.dart';
import 'package:breethe/core/app_colors.dart';
import 'package:breethe/presentation/features/auth/widgets/auth_button.dart';
import 'package:breethe/presentation/features/auth/widgets/auth_textField.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OTPEnterScreen extends StatelessWidget {
  const OTPEnterScreen({super.key});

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
                height: 330,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 33),
                    Text(
                      'OTP Verification',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Enter the OTP sent to your email',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w300,
                        color: Colors.white.withValues(alpha: 0.50),
                      ),
                    ),
                    SizedBox(height: 14),
                    
                    SizedBox(height: 8),
                    MaterialPinField(
                      length: 6,
                      theme: MaterialPinTheme(
                        cellSize: Size(39, 37),
                        filledFillColor: Colors.transparent,
                        fillColor: Colors.transparent,
                        focusedFillColor: Colors.transparent,
                        focusedBorderColor: Colors.white,
                        cursorColor: Colors.white,
                        cursorHeight: 20,
                        borderColor: Colors.white,
                        textStyle: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                        
                      ),
                    ),
                
                    SizedBox(height: 24),
                    AuthButton(text: "Verify", onPressed: () {
                      
                    }),
                    SizedBox(height: 15),
                    Center(
                      child: Text(
                        "Resend available in 00:19",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w300,
                          color: Colors.white.withValues(alpha: 0.50),
                        ),
                      ),
                    ),
                    Center(
                      child: TextButton(
                        onPressed: () {
                          // Handle resend OTP logic here
                        },
                        child: Text(
                          "Resend OTP",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.hyperBlue,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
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