import 'package:flutter/material.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Text(
          'Welcome Back',
          style: TextStyle(
            color: Color(0xFF8F8CFF),
            fontSize: 22,
            fontWeight: FontWeight.w800,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'مرحباً بعودتك',
          style: TextStyle(
            color: Color(0xFF8A93A8),
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}