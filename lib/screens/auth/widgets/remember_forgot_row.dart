import 'package:flutter/material.dart';

class RememberForgotRow extends StatelessWidget {
  final bool rememberMe;
  final VoidCallback onRememberTap;
  final VoidCallback onForgotTap;

  const RememberForgotRow({
    super.key,
    required this.rememberMe,
    required this.onRememberTap,
    required this.onForgotTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: onRememberTap,
          child: Row(
            children: [
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: rememberMe
                      ? const Color(0xFF32D4FF)
                      : Colors.transparent,
                  border: Border.all(
                    color: const Color(0xFF2A334A),
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: rememberMe
                    ? const Icon(
                        Icons.check,
                        size: 12,
                        color: Colors.black,
                      )
                    : null,
              ),
              const SizedBox(width: 8),
              const Text(
                'Remember me',
                style: TextStyle(
                  color: Color(0xFF8A93A8),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        const Spacer(),
        GestureDetector(
          onTap: onForgotTap,
          child: const Text(
            'Forgot password?',
            style: TextStyle(
              color: Color(0xFF32D4FF),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}