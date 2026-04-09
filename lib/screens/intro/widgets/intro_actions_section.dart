import 'package:flutter/material.dart';

class IntroActionsSection extends StatelessWidget {
  final Widget primaryButton;
  final Widget secondaryButton;

  const IntroActionsSection({
    super.key,
    required this.primaryButton,
    required this.secondaryButton,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 18),
        primaryButton,
        const SizedBox(height: 10),
        secondaryButton,
      ],
    );
  }
}