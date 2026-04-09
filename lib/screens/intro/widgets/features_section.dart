import 'package:flutter/material.dart';
import 'feature_card.dart';

class FeaturesSection extends StatelessWidget {
  final List<Map<String, dynamic>> features;

  const FeaturesSection({
    super.key,
    required this.features,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 28),
        const Text(
          "Everything You Need to Succeed",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Color(0xFF8F8CFF),
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          "كل ما تحتاجه للنجاح في رحلتك المهنية",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Color(0xFF8A93A8),
            fontSize: 11,
          ),
        ),
        const SizedBox(height: 18),
        ...features.map(
          (item) => FeatureCard(
            icon: item["icon"] as IconData,
            title: item["title"] as String,
            subtitle: item["subtitle"] as String,
          ),
        ),
      ],
    );
  }
}