import 'package:flutter/material.dart';

class AuthTabs extends StatelessWidget {
  final bool isSignInSelected;
  final VoidCallback onSignInTap;
  final VoidCallback onSignUpTap;

  const AuthTabs({
    super.key,
    required this.isSignInSelected,
    required this.onSignInTap,
    required this.onSignUpTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2238),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: AuthTabItem(
              text: 'Sign In',
              isSelected: isSignInSelected,
              onTap: onSignInTap,
            ),
          ),
          Expanded(
            child: AuthTabItem(
              text: 'Sign Up',
              isSelected: !isSignInSelected,
              onTap: onSignUpTap,
            ),
          ),
        ],
      ),
    );
  }
}

class AuthTabItem extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const AuthTabItem({
    super.key,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(11),
          gradient: isSelected
              ? const LinearGradient(
                  colors: [
                    Color(0xFF5B7CFF),
                    Color(0xFF32D4FF),
                  ],
                )
              : null,
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: isSelected ? Colors.white : const Color(0xFF8A93A8),
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}