import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class ScreenHeader extends StatelessWidget {
  final String title;

  const ScreenHeader({super.key, required this.title});

  static const double _buttonSize = 36;
  static const double _buttonGap = 8;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Title stays clear of the back button on both sides so it
          // never renders underneath it, and truncates instead of
          // overflowing when it's long.
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: _buttonSize + _buttonGap,
            ),
            child: Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.onest(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1B1C1C),
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: () => Get.back(),
              child: Container(
                width: _buttonSize,
                height: _buttonSize,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Color(0xFF21B8E0), Color(0xFF1668D6)],
                  ),
                ),
                child: const Icon(
                  Icons.chevron_left,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}