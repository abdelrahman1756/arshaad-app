import 'package:flutter/material.dart';

class CustomAnimatedButton extends StatefulWidget {
  final String text;
  final VoidCallback onTap;
  final double height;
  final double borderRadius;
  final double fontSize;
  final FontWeight fontWeight;
  final List<Color>? gradientColors;
  final Color? backgroundColor;
  final Color textColor;
  final Color? borderColor;
  final List<BoxShadow>? boxShadow;
  final EdgeInsetsGeometry? padding;

  const CustomAnimatedButton({
    super.key,
    required this.text,
    required this.onTap,
    this.height = 48,
    this.borderRadius = 12,
    this.fontSize = 13,
    this.fontWeight = FontWeight.w600,
    this.gradientColors,
    this.backgroundColor,
    this.textColor = Colors.white,
    this.borderColor,
    this.boxShadow,
    this.padding,
  });

  @override
  State<CustomAnimatedButton> createState() => _CustomAnimatedButtonState();
}

class _CustomAnimatedButtonState extends State<CustomAnimatedButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        setState(() {
          _isPressed = true;
        });
      },
      onTapUp: (_) {
        setState(() {
          _isPressed = false;
        });
      },
      onTapCancel: () {
        setState(() {
          _isPressed = false;
        });
      },
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _isPressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: Container(
          width: double.infinity,
          height: widget.padding == null ? widget.height : null,
          padding: widget.padding,
          decoration: BoxDecoration(
            color: widget.gradientColors == null ? widget.backgroundColor : null,
            gradient: widget.gradientColors != null
                ? LinearGradient(colors: widget.gradientColors!)
                : null,
            borderRadius: BorderRadius.circular(widget.borderRadius),
            border: widget.borderColor != null
                ? Border.all(color: widget.borderColor!)
                : null,
            boxShadow: widget.boxShadow,
          ),
          child: Center(
            child: Text(
              widget.text,
              style: TextStyle(
                color: widget.textColor,
                fontSize: widget.fontSize,
                fontWeight: widget.fontWeight,
              ),
            ),
          ),
        ),
      ),
    );
  }
}