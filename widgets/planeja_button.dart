import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';

class PlanejaButton extends StatefulWidget {
  const PlanejaButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isExpanded = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isExpanded;

  @override
  State<PlanejaButton> createState() => _PlanejaButtonState();
}

class _PlanejaButtonState extends State<PlanejaButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final button = GestureDetector(
      onTapDown: widget.onPressed != null ? (_) => setState(() => _isPressed = true) : null,
      onTapUp: widget.onPressed != null ? (_) => setState(() => _isPressed = false) : null,
      onTapCancel: widget.onPressed != null ? () => setState(() => _isPressed = false) : null,
      onTap: widget.onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        transform: Matrix4.identity()
          ..scaleByDouble(_isPressed ? 0.97 : 1.0, _isPressed ? 0.97 : 1.0, 1.0, 1.0),
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          gradient: widget.onPressed != null
              ? AppColors.buttonGradient
              : LinearGradient(
                  colors: [
                    AppColors.vibrantPurple.withValues(alpha: 0.4),
                    AppColors.vibrantPurple.withValues(alpha: 0.3),
                  ],
                ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.black, width: 1.5),
          boxShadow: widget.onPressed != null
              ? [
                  BoxShadow(
                    color: AppColors.vibrantPurple.withValues(alpha: 0.35),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ]
              : null,
        ),
        child: Center(
          child: Text(
            widget.label,
            style: GoogleFonts.outfit(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: AppColors.white,
              letterSpacing: 0.3,
            ),
          ),
        ),
      ),
    );

    if (widget.isExpanded) {
      return SizedBox(width: double.infinity, child: button);
    }
    return button;
  }
}

class PlanejaTextLink extends StatelessWidget {
  const PlanejaTextLink({
    super.key,
    required this.prefix,
    required this.linkText,
    required this.onTap,
  });

  final String prefix;
  final String linkText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: RichText(
        text: TextSpan(
          style: GoogleFonts.outfit(
            fontSize: 15,
            color: AppColors.lightGrey,
          ),
          children: [
            TextSpan(text: '$prefix '),
            TextSpan(
              text: linkText,
              style: GoogleFonts.outfit(
                fontSize: 15,
                color: AppColors.vibrantPurpleLight,
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.underline,
                decorationColor: AppColors.vibrantPurpleLight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
