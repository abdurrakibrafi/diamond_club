import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/data/models/people_places_models.dart';
import 'package:diamond_club/widgets/app_image.dart';
import 'package:flutter/material.dart';

class ScholarCard extends StatelessWidget {
  const ScholarCard({
    super.key,
    required this.item,
    this.expanded = false,
    this.onTap,
  });

  final ScholarItem item;

  /// true hole parent er pura height nibe (details slider), full text dekhabe
  final bool expanded;

  /// null na hole list mode: text truncate + "See details >"
  final VoidCallback? onTap;

  static const Color gold = Color(0xFFF2CC5A);
  static const double avatarSize = 132;
  static const double photoSize = 128; // photo-r size
  static const double topGap = 4;     // upore gold-er thickness
  static const double sideGap = (avatarSize - photoSize) / 2; // pashe gold-er thickness (6)

  @override
  Widget build(BuildContext context) {
    const radius = avatarSize / 2;
    final isList = onTap != null;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: radius),
            child: Container(
              width: double.infinity,
              height: expanded ? double.infinity : null,
              padding: const EdgeInsets.fromLTRB(16, radius + 16, 16, 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: gold),
              ),
              child: Column(
                mainAxisSize: expanded ? MainAxisSize.max : MainAxisSize.min,
                children: [
                  Text(
                    item.name.toUpperCase(),
                    textAlign: TextAlign.center,
                    style: AppText.sans(
                      size: 16,
                      weight: FontWeight.w600,
                      color: DcColors.textDark,
                      letterSpacing: 0.3,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (expanded)
                    Expanded(
                      child: SingleChildScrollView(
                        child: Text(
                          item.detail,
                          textAlign: TextAlign.center,
                          style: AppText.sans(
                            size: 14,
                            color: DcColors.textDark,
                            height: 1.5,
                          ),
                        ),
                      ),
                    )
                  else
                    Text(
                      item.summary,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: AppText.sans(
                        size: 14,
                        color: DcColors.textGrey,
                        height: 1.45,
                      ),
                    ),
                  if (isList) ...[
                    const SizedBox(height: 10),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'See details',
                          style: AppText.sans(
                            size: 14,
                            weight: FontWeight.w500,
                            color: DcColors.textDark,
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right,
                          size: 22,
                          color: DcColors.textDark,
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
          SizedBox(
            width: avatarSize,
            height: avatarSize,
            child: Stack(
              children: [
                // Gold layer
                Container(
                  width: avatarSize,
                  height: avatarSize,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: gold,
                  ),
                ),
                // Photo
                Positioned(
                  top: topGap,
                  left: sideGap,
                  right: sideGap,
                  bottom: avatarSize - topGap - photoSize,
                  child: ClipOval(child: AppImage(item.image)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}