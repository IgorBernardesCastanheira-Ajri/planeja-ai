import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';

class PlanejaTextField extends StatelessWidget {
  const PlanejaTextField({
    super.key,
    required this.label,
    this.obscureText = false,
    this.controller,
    this.maxLines = 1,
    this.hintText,
    this.onSubmitted,
    this.onChanged,
    this.showLabel = true,
    this.expands = false,
  });

  final String label;
  final bool obscureText;
  final TextEditingController? controller;
  final int maxLines;
  final String? hintText;
  final ValueChanged<String>? onSubmitted;
  final ValueChanged<String>? onChanged;
  final bool showLabel;
  final bool expands;

  @override
  Widget build(BuildContext context) {
    final textField = TextField(
      controller: controller,
      obscureText: obscureText,
      maxLines: expands ? null : maxLines,
      expands: expands,
      textAlignVertical:
          expands ? TextAlignVertical.top : TextAlignVertical.center,
      onSubmitted: onSubmitted,
      onChanged: onChanged,
      style: GoogleFonts.outfit(
        color: AppColors.white,
        fontSize: 16,
      ),
      decoration: InputDecoration(
        hintText: hintText,
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showLabel)
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: Text(
              label,
              style: GoogleFonts.outfit(
                fontSize: 14,
                color: AppColors.lightGrey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        if (expands) Expanded(child: textField) else textField,
      ],
    );
  }
}

class PlanejaCard extends StatelessWidget {
  const PlanejaCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
  });

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.black, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: AppColors.vibrantPurple.withValues(alpha: 0.12),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}
