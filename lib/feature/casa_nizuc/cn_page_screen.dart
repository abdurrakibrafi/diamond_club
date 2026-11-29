import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/feature/casa_nizuc/cn_data.dart';
import 'package:diamond_club/feature/casa_nizuc/cn_models.dart';
import 'package:diamond_club/feature/casa_nizuc/cn_widgets.dart';
import 'package:diamond_club/widgets/app_back_button.dart';
import 'package:diamond_club/widgets/hero_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

/// Casa Nizuc section er page (hub, About, Overview, Dining, GKDE, Shabbat,
/// Calendar, Events). Route argument = CnData er page key.
class CnPageScreen extends StatelessWidget {
  const CnPageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final key = Get.arguments is String ? Get.arguments as String : CnData.home;
    final CnPageModel page = CnData.page(key);
    final topPadding = MediaQuery.of(context).padding.top;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: GestureDetector(
          onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
          child: Stack(
            children: [
              ListView(
                padding: EdgeInsets.zero,
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                children: [
                  HeroHeader(
                    image: page.heroImage,
                    title: page.title,
                    subtitle: page.subtitle,
                  ),
                  if (page.showNav) const _SectionNav(),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final block in page.blocks) ...[
                          CnBlockView(block),
                          const SizedBox(height: 16),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              Positioned(
                top: topPadding + 8,
                left: 20,
                child: const AppBackButton(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Web er Casa Nizuc menu (About, Overview, Rooms & Resort, ...)
class _SectionNav extends StatelessWidget {
  const _SectionNav();

  @override
  Widget build(BuildContext context) {
    final items = CnData.nav;
    return SizedBox(
      height: 56,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 6),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) => GestureDetector(
          onTap: items[i].$2,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              border: Border.all(color: DcColors.primary),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              items[i].$1,
              style: AppText.sans(
                size: 13,
                weight: FontWeight.w600,
                color: DcColors.primary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
