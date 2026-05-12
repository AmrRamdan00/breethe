import 'package:flutter/material.dart';

class AuthTextfield extends StatefulWidget {
  const AuthTextfield({
    super.key,
    this.hintText = 'Enter your email',
    this.controller,
    this.keyboardType,
    this.isPassword = false,
    this.showPasswordToggle = true,
    this.obscureInitially = true,
  });

  final String hintText;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final bool isPassword;
  final bool showPasswordToggle;
  final bool obscureInitially;

  @override
  State<AuthTextfield> createState() => _AuthTextfieldState();
}

class _AuthTextfieldState extends State<AuthTextfield> {
  late bool _obscure;

  @override
  void initState() {
    super.initState();
    _obscure = widget.isPassword ? widget.obscureInitially : false;
  }

  @override
  void didUpdateWidget(covariant AuthTextfield oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isPassword != widget.isPassword) {
      _obscure = widget.isPassword ? widget.obscureInitially : false;
    }
  }

  Widget build(BuildContext context) {
    final showToggle = widget.isPassword && widget.showPasswordToggle;

    return SizedBox(
      height: 36,
      child: TextField(
        controller: widget.controller,
        keyboardType: widget.keyboardType,
        obscureText: widget.isPassword ? _obscure : false,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w300,
          color: Colors.white,
        ),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          hintText: widget.hintText,
          hintStyle: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w300,
            color: Colors.white.withValues(alpha: 0.50),
          ),
          suffixIcon: showToggle
              ? IconButton(
                  onPressed: () {
                    setState(() => _obscure = !_obscure);
                  },
                  icon: Icon(
                    _obscure ? Icons.visibility_off : Icons.visibility,
                    color: Colors.white.withValues(alpha: 0.70),
                    size: 18,
                  ),
                )
              : null,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.white, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.white, width: 1),
          ),
        ),
      ),
    );
  }
}
