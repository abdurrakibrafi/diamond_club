import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/feature/profile/rate_us/rate_us_controller.dart';
import 'package:diamond_club/widgets/app_back_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class RateUsScreen extends GetView<RateUsController> {
  const RateUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 8, 20, 0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: AppBackButton(),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
                  children: [
                    Text(
                      'Rate Us',
                      style: AppText.sans(
                        size: 24,
                        weight: FontWeight.w500,
                        color: DcColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.fromLTRB(20, 32, 20, 28),
                      decoration: BoxDecoration(
                        color: DcColors.surface,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Image.asset(ImagesLink.logo, width: 96, height: 96),
                          const SizedBox(height: 20),
                          Text(
                            'Enjoying Diamond Club?',
                            textAlign: TextAlign.center,
                            style: AppText.serif(
                              size: 28,
                              weight: FontWeight.w700,
                              color: DcColors.textDark,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Your rating helps other guests discover us and '
                            'helps us keep improving your experience.',
                            textAlign: TextAlign.center,
                            style: AppText.sans(
                              size: 14,
                              color: DcColors.textGrey,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 24),
                          Obx(
                            () => Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                for (int i = 1; i <= 5; i++)
                                  IconButton(
                                    onPressed: () => controller.setRating(i),
                                    iconSize: 40,
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(
                                      minWidth: 48,
                                      minHeight: 48,
                                    ),
                                    icon: Icon(
                                      i <= controller.rating.value
                                          ? Icons.star_rounded
                                          : Icons.star_outline_rounded,
                                      color: i <= controller.rating.value
                                          ? DcColors.gold
                                          : DcColors.textGrey
                                              .withValues(alpha: 0.5),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Obx(
                            () => Text(
                              controller.label,
                              style: AppText.sans(
                                size: 14,
                                weight: FontWeight.w500,
                                color: DcColors.textDark,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    Obx(
                      () => SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: controller.rating.value == 0
                              ? null
                              : controller.rateOnStore,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: DcColors.primary,
                            foregroundColor: Colors.white,
                            disabledBackgroundColor:
                                DcColors.primary.withValues(alpha: 0.35),
                            disabledForegroundColor: Colors.white,
                            elevation: 0,
                            shape: const StadiumBorder(),
                          ),
                          child: Text(
                            'Rate on ${controller.storeName}',
                            style: AppText.sans(
                              size: 14,
                              weight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: Get.back,
                      child: Text(
                        'Maybe later',
                        style: AppText.sans(
                          size: 14,
                          weight: FontWeight.w500,
                          color: DcColors.textGrey,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
