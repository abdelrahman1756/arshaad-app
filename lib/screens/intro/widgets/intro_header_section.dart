import 'package:flutter/material.dart';

class IntroHeaderSection extends StatelessWidget {
  const IntroHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(height: 14),
        Text(
          "Navigate Your Future",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Color(0xFF8F8CFF),
            fontSize: 31,
            fontWeight: FontWeight.w800,
            height: 1.15,
          ),
        ),
        SizedBox(height: 8),
        Text(
          "اكتشف مسارك المهني بثقة",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Color(0xFFB8C0D4),
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 6),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            "AI-powered career guidance platform helping students discover their perfect path",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF7F8BA3),
              fontSize: 11,
              height: 1.45,
            ),
          ),
        ),
      ],
    );
  }
}