import 'package:flutter/material.dart';

class AuthTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData prefixIcon;
  final bool obscureText;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;
  final void Function(String)? onFieldSubmitted;
  final FocusNode? focusNode;
final FocusNode? nextFocusNode;

  const AuthTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.prefixIcon,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.validator,
    this.suffixIcon,
    this.onFieldSubmitted, this.focusNode, this.nextFocusNode,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2238),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFF2A334A),
        ),
      ),
child: TextFormField(
  controller: controller,
  obscureText: obscureText,
  keyboardType: keyboardType,
  textInputAction: textInputAction,
  validator: validator,
  focusNode: focusNode,
  onFieldSubmitted: (value) {
    if (nextFocusNode != null) {
      FocusScope.of(context).requestFocus(nextFocusNode);
    } else {
      onFieldSubmitted?.call(value);
    }
  },
  style: const TextStyle(color: Colors.white),
  decoration: InputDecoration(
    icon: Icon(
      prefixIcon,
      color: const Color(0xFF8A93A8),
    ),
    hintText: hintText,
    hintStyle: const TextStyle(
      color: Color(0xFF8A93A8),
    ),
    border: InputBorder.none,
    errorStyle: const TextStyle(
      color: Colors.redAccent,
      fontSize: 12,
    ),
    suffixIcon: suffixIcon,
  ),
),
    );
  }
}