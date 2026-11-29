import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/feature/profile/terms/terms_data.dart';
import 'package:diamond_club/feature/profile/widgets/legal_page.dart';
import 'package:flutter/material.dart';

/// Terms and Conditions: web er moto program onujayi
/// (Diamond Club Reserve, Guettaway, Casa Nizuc by DCV).
class TermsScreen extends StatefulWidget {
  const TermsScreen({super.key});

  @override
  State<TermsScreen> createState() => _TermsScreenState();
}

class _TermsScreenState extends State<TermsScreen> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    final program = TermsData.programs[_selected];
    return LegalPage(
      title: 'Terms and Conditions',
      intro: program.intro,
      sections: program.sections,
      header: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (int i = 0; i < TermsData.programs.length; i++)
                GestureDetector(
                  onTap: () => setState(() => _selected = i),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color:
                          i == _selected ? DcColors.primary : DcColors.surface,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      TermsData.programs[i].name,
                      style: AppText.sans(
                        size: 13,
                        weight: FontWeight.w600,
                        color:
                            i == _selected ? Colors.white : DcColors.textDark,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            program.subtitle,
            style: AppText.sans(
              size: 13,
              weight: FontWeight.w600,
              color: DcColors.gold,
            ),
          ),
        ],
      ),
    );
  }
}
