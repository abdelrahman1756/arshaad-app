import 'package:flutter/material.dart';
import 'stat_card.dart';

class StatsSection extends StatelessWidget {
  final List<Map<String, String>> stats;

  const StatsSection({
    super.key,
    required this.stats,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 26),
        ...stats.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: StatCard(
              value: item["value"]!,
              label: item["label"]!,
            ),
          ),
        ),
      ],
    );
  }
}