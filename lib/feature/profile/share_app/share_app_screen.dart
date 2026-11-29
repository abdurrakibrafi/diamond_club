import 'package:diamond_club/config/app_links.dart';
import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/feature/profile/share_app/share_app_controller.dart';
import 'package:diamond_club/widgets/app_back_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class ShareAppScreen extends GetView<ShareAppController> {
  const ShareAppScreen({super.key});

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
                      'Share this App',
                      style: AppText.sans(
                        size: 24,
                        weight: FontWeight.w500,
                        color: DcColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.fromLTRB(20, 28, 20, 24),
                      decoration: BoxDecoration(
                        color: DcColors.surface,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Image.asset(ImagesLink.logo, width: 96, height: 96),
                          const SizedBox(height: 16),
                          Text(
                            AppLinks.appName,
                            textAlign: TextAlign.center,
                            style: AppText.serif(
                              size: 26,
                              weight: FontWeight.w700,
                              color: DcColors.textDark,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Know someone planning a getaway, a Passover '
                            'program or a simcha? Share the app with friends '
                            'and family.',
                            textAlign: TextAlign.center,
                            style: AppText.sans(
                              size: 14,
                              color: DcColors.textGrey,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'App link',
                      style: AppText.sans(
                        size: 14,
                        weight: FontWeight.w600,
                        color: DcColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.only(left: 16),
                      decoration: BoxDecoration(
                        border: Border.all(color: DcColors.divider),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              controller.link,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppText.sans(
                                size: 14,
                                color: DcColors.textGrey,
                              ),
                            ),
                          ),
                          IconButton(
                            tooltip: 'Copy link',
                            onPressed: controller.copyLink,
                            icon: const Icon(
                              Icons.copy_rounded,
                              size: 20,
                              color: DcColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    Builder(
                      builder: (btnContext) => SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            final box =
                                btnContext.findRenderObject() as RenderBox?;
                            controller.share(
                              box == null
                                  ? null
                                  : box.localToGlobal(Offset.zero) & box.size,
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: DcColors.primary,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: const StadiumBorder(),
                          ),
                          icon: const Icon(Icons.ios_share_rounded, size: 20),
                          label: Text(
                            'Share',
                            style: AppText.sans(
                              size: 14,
                              weight: FontWeight.w700,
                            ),
                          ),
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
