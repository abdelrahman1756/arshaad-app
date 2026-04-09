import 'package:flutter/material.dart';

class DividerText extends StatelessWidget {
  const DividerText({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: Divider(
            color: Color(0xFF2A334A),
            thickness: 1,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            'or email',
            style: TextStyle(
              color: Color(0xFF8A93A8),
              fontSize: 12,
            ),
          ),
        ),
        Expanded(
          child: Divider(
            color: Color(0xFF2A334A),
            thickness: 1,
          ),
        ),
      ],
    );
  }
}