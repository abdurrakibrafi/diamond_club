import 'package:diamond_club/feature/profile/widgets/legal_page.dart';
import 'package:flutter/material.dart';

/// TODO: eta placeholder text — website e kono privacy policy nai
/// (/privacy 404). Publish er age client/legal team er final
/// Privacy Policy diye replace korte hobe.
const List<LegalSection> _sections = [
  LegalSection(
    '1. Information We Collect',
    'When you submit an inquiry or contact us through the app, we collect '
        'the details you provide, such as your name, email address, phone '
        'number, travel dates, number of guests and any message or '
        'preferences you share. We do not require an account to browse the '
        'app.',
  ),
  LegalSection(
    '2. How We Use Your Information',
    'We use your information to respond to your inquiries, plan and confirm '
        'your vacation, Passover program, wedding or event, send you '
        'information you have requested, and improve our services.',
  ),
  LegalSection(
    '3. Sharing Your Information',
    'We do not sell your personal information. We share it only with the '
        'resorts, hotels and service partners needed to arrange your stay or '
        'event, or when required by law.',
  ),
  LegalSection(
    '4. Third-Party Services',
    'The app uses third-party services to load images and fonts, and may '
        'open external apps such as maps, phone, email, WhatsApp or '
        'Instagram when you choose to. Those services handle your data '
        'under their own privacy policies.',
  ),
  LegalSection(
    '5. Data Security',
    'We take reasonable measures to protect your information. However, no '
        'method of transmission or storage is completely secure, and we '
        'cannot guarantee absolute security.',
  ),
  LegalSection(
    '6. Data Retention',
    'We keep your information only as long as needed to provide our '
        'services, meet legal obligations and resolve disputes.',
  ),
  LegalSection(
    '7. Your Rights',
    'You may ask us to access, correct or delete the personal information we '
        'hold about you, or to stop sending you marketing messages, by '
        'contacting us using the details below.',
  ),
  LegalSection(
    '8. Children\'s Privacy',
    'The app is not directed at children under 13, and we do not knowingly '
        'collect personal information from them.',
  ),
  LegalSection(
    '9. Changes to This Policy',
    'We may update this Privacy Policy from time to time. The "Last updated" '
        'date above shows when it was last revised.',
  ),
  LegalSection(
    '10. Contact Us',
    'Diamond Club Vacations\n5120 13th Avenue, Brooklyn, NY 11219\n'
        'info@dcvacations.com · 212-927-4000',
  ),
];

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const LegalPage(
      title: 'Privacy Policy',
      lastUpdated: 'November 28, 2026',
      intro: 'Diamond Club Vacations respects your privacy. This policy '
          'explains what information we collect through the app, how we use '
          'it and the choices you have.',
      sections: _sections,
    );
  }
}
