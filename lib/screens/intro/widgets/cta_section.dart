import 'package:flutter/material.dart';

class CtaSection extends StatelessWidget {
  final Widget button;

  const CtaSection({
    super.key,
    required this.button,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      decoration: BoxDecoration(
        color: const Color(0xFF11192C),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFF2A334A),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1428A9FF),
            blurRadius: 24,
            spreadRadius: 1,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          const Icon(
            Icons.adjust_rounded,
            color: Color(0xFF32D4FF),
            size: 24,
          ),
          const SizedBox(height: 12),
          const Text(
            "Ready to Find Your Path?",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF8F8CFF),
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Join thousands of students who have discovered their perfect career match",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF8A93A8),
              fontSize: 11,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            "انضم لآلاف الطلاب الذين اكتشفوا مسارهم المهني المثالي",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF8A93A8),
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 20),
          button,
        ],
      ),
    );
  }
}