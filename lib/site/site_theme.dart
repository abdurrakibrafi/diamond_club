import 'package:diamond_club/config/app_text.dart';
import 'package:flutter/material.dart';

/// Colors and text styles taken from the website's stylesheet
/// (diamond-club-main.vercel.app): cream background, ink text, gold accents.
class SiteColors {
  SiteColors._();

  static const Color cream = Color(0xFFFBF7EF);
  static const Color paper = Color(0xFFFFFCF6);
  static const Color ink = Color(0xFF131313);
  static const Color inkSoft = Color(0xFF5E6062);
  static const Color gold = Color(0xFFB88124);
  static const Color goldLight = Color(0xFFE4BD60);
  static const Color border = Color(0x47C89A3B);
  static const Color error = Color(0xFFB3261E);

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [goldLight, gold],
  );
}

class SiteText {
  SiteText._();

  static TextStyle title(double size, {Color color = SiteColors.ink}) =>
      AppText.serif(size: size, weight: FontWeight.w600, color: color, height: 1.12);

  static TextStyle body({double size = 15, Color color = SiteColors.inkSoft, FontWeight weight = FontWeight.w400}) =>
      AppText.sans(size: size, color: color, weight: weight, height: 1.6);

  static TextStyle eyebrow({Color color = SiteColors.gold}) =>
      AppText.sans(size: 12, weight: FontWeight.w700, color: color, letterSpacing: 1.6);

  static TextStyle link({Color color = SiteColors.gold}) =>
      AppText.sans(size: 14, weight: FontWeight.w700, color: color, letterSpacing: 0.3);
}

/// Image helper for converted site images (assets/images/site/*.webp).
String siteImage(String name) => 'assets/images/site/$name';
