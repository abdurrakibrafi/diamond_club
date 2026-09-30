import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/data/models/amenity_models.dart';
import 'package:diamond_club/feature/event_details/widgets/details_widgets.dart';
import 'package:diamond_club/feature/wellness/wellness_controller.dart';
import 'package:diamond_club/widgets/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class WellnessScreen extends GetView<WellnessController> {
  const WellnessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = controller;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              const DetailsTopBar(),
              Expanded(
                // ListView na, SingleChildScrollView: sob section build thake,
                // tai tab tap e ensureVisible kaj kore
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Wellness & Fitness',
                        style: AppText.sans(
                          size: 24,
                          weight: FontWeight.w600,
                          color: DcColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _tabs(),
                      const SizedBox(height: 20),
                      for (int i = 0; i < c.sections.length; i++)
                        Column(
                          key: c.sectionKeys[i],
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              c.sections[i].title,
                              style: AppText.sans(
                                size: 20,
                                weight: FontWeight.w500,
                                color: DcColors.textDark,
                              ),
                            ),
                            const SizedBox(height: 4),
                            for (int j = 0;
                            j < c.sections[i].items.length;
                            j++)
                              _WellnessRow(
                                item: c.sections[i].items[j],
                                showDivider:
                                j != c.sections[i].items.length - 1,
                                onTap: () =>
                                    c.onItemTap(c.sections[i].items[j]),
                              ),
                            const SizedBox(height: 20),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tabs() {
    return Obx(
          () => Row(
        children: [
          for (int i = 0; i < controller.sections.length; i++) ...[
            if (i > 0) const SizedBox(width: 16),
            GestureDetector(
              onTap: () => controller.onTabTap(i),
              behavior: HitTestBehavior.opaque,
              child: Text(
                controller.sections[i].title,
                style: AppText.sans(
                  size: 16,
                  weight: controller.selectedTab.value == i
                      ? FontWeight.w600
                      : FontWeight.w400,
                  color: controller.selectedTab.value == i
                      ? DcColors.textDark
                      : DcColors.textGrey,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _WellnessRow extends StatelessWidget {
  const _WellnessRow({
    required this.item,
    required this.showDivider,
    required this.onTap,
  });

  final WellnessItem item;
  final bool showDivider;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: SizedBox(
                    width: 110,
                    height: 110,
                    child: AppImage(item.image),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: AppText.sans(
                          size: 16,
                          weight: FontWeight.w500,
                          color: DcColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.sans(
                          size: 14,
                          color: DcColors.textDark,
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'See details',
                            style: AppText.sans(
                              size: 14,
                              weight: FontWeight.w600,
                              color: DcColors.textDark,
                            ),
                          ),
                          const Icon(
                            Icons.chevron_right,
                            size: 14,
                            color: DcColors.textDark,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (showDivider) const Divider(height: 1, color: DcColors.divider),
        ],
      ),
    );
  }
}