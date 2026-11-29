import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/widgets/app_back_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LegalSection {
  final String title;
  final String body;
  const LegalSection(this.title, this.body);
}

/// Terms of Services / Privacy Policy er common layout.
class LegalPage extends StatelessWidget {
  const LegalPage({
    super.key,
    required this.title,
    required this.sections,
    this.lastUpdated,
    this.intro,
    this.header,
  });

  final String title;

  /// Null hole "Last updated" line dekhabe na
  final String? lastUpdated;
  final String? intro;

  /// Title er niche extra widget (e.g. Terms e program selector)
  final Widget? header;
  final List<LegalSection> sections;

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
                      title,
                      style: AppText.sans(
                        size: 24,
                        weight: FontWeight.w500,
                        color: DcColors.textDark,
                      ),
                    ),
                    if (lastUpdated != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Last updated: $lastUpdated',
                        style:
                            AppText.sans(size: 13, color: DcColors.textGrey),
                      ),
                    ],
                    const SizedBox(height: 16),
                    if (header != null) ...[
                      header!,
                      const SizedBox(height: 20),
                    ],
                    if (intro != null) ...[
                      Text(intro!, style: _bodyStyle),
                      const SizedBox(height: 22),
                    ],
                    for (final s in sections) ...[
                      Text(
                        s.title,
                        style: AppText.sans(
                          size: 16,
                          weight: FontWeight.w600,
                          color: DcColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(s.body, style: _bodyStyle),
                      const SizedBox(height: 22),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  TextStyle get _bodyStyle => AppText.sans(
    size: 14,
    color: DcColors.textGrey,
    height: 1.55,
  );
}
