import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:diamond_club/widgets/asset_backdrop.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Back button + Inquire pill
class DetailsTopBar extends StatelessWidget {
  const DetailsTopBar({super.key});

  static final Color _bg = const Color(0xFF5A5A5A).withValues(alpha: 0.85);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: Get.back,
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(color: _bg, shape: BoxShape.circle),
              child: const Icon(Icons.chevron_left, color: Colors.white, size: 22),
            ),
          ),
          GestureDetector(
            onTap: () => Get.toNamed(AppRoutes.INQUIRYSCREEN),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                color: _bg,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Inquire',
                style: AppText.sans(size: 12, weight: FontWeight.w500),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Niche rounded hero image, upore TopBar, niche [child]
class DetailsHero extends StatelessWidget {
  const DetailsHero({
    super.key,
    required this.image,
    required this.child,
    this.height = 230,
    this.alignment = Alignment.bottomLeft,
  });

  final String image;
  final Widget child;
  final double height;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return SizedBox(
      height: height + topPadding,
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
        child: Stack(
          fit: StackFit.expand,
          children: [
            AssetBackdrop(image: image, topOpacity: 0.15, bottomOpacity: 0.65),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SafeArea(bottom: false, child: const DetailsTopBar()),
            ),
            Align(
              alignment: alignment,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: child,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Image card, label niche-bame
class ImageTileCard extends StatelessWidget {
  const ImageTileCard({
    super.key,
    required this.image,
    required this.label,
    required this.onTap,
    this.height = 96,
  });

  final String image;
  final String label;
  final VoidCallback onTap;
  final double height;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          height: height,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              AssetBackdrop(image: image, topOpacity: 0.05, bottomOpacity: 0.7),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    label,
                    style: AppText.sans(size: 13, weight: FontWeight.w500),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 10),
      child: Text(
        text,
        style: AppText.sans(
          size: 16,
          weight: FontWeight.w700,
          color: DcColors.textDark,
        ),
      ),
    );
  }
}