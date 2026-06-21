import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';

class PlanejaScaffold extends StatelessWidget {
  const PlanejaScaffold({
    super.key,
    required this.body,
    this.showBackButton = false,
  });

  final Widget body;
  final bool showBackButton;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: Stack(
            children: [
              Positioned(
                top: -80,
                right: -60,
                child: Container(
                  width: 220,
                  height: 220,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.vibrantPurple.withValues(alpha: 0.08),
                  ),
                ),
              ),
              Positioned(
                bottom: 100,
                left: -40,
                child: Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.vibrantPurple.withValues(alpha: 0.05),
                  ),
                ),
              ),
              Column(
                children: [
                  if (showBackButton)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8, top: 4),
                        child: IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: AppColors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  Expanded(child: body),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PlanejaHeader extends StatelessWidget {
  const PlanejaHeader({
    super.key,
    this.subtitle,
    this.welcomeText,
  });

  final String? subtitle;
  final String? welcomeText;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (welcomeText != null) ...[
          Text(
            welcomeText!,
            style: GoogleFonts.outfit(
              fontSize: 16,
              color: AppColors.lightGrey,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 8),
        ],
        ShaderMask(
          shaderCallback: (bounds) => AppColors.buttonGradient.createShader(bounds),
          child: Text(
            'Planeja aí',
            style: GoogleFonts.outfit(
              fontSize: welcomeText != null ? 42 : 32,
              fontWeight: FontWeight.w800,
              color: AppColors.white,
              letterSpacing: -0.5,
            ),
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.darkPurple.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.black),
            ),
            child: Text(
              subtitle!,
              style: GoogleFonts.outfit(
                fontSize: 15,
                color: AppColors.lightGrey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
