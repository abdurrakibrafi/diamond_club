import 'package:diamond_club/config/imagesUrl.dart';
import 'package:flutter/material.dart';

/// Source: https://diamond-club-main.vercel.app/contact

class ContactLine {
  final IconData icon;
  final String label;
  final String value;
  final String url;

  const ContactLine({
    required this.icon,
    required this.label,
    required this.value,
    required this.url,
  });
}

class ContactBrand {
  final String name;
  final String logo;
  final List<ContactLine> lines;

  const ContactBrand({
    required this.name,
    required this.logo,
    required this.lines,
  });
}

class ContactData {
  ContactData._();

  static const String title = 'Contact Us';
  static const String subtitle =
      'We look forward to curating your extraordinary\nkosher luxury vacation.';
  static const String intro =
      'Have questions about our programs, destinations, or bespoke services? '
      'Send us a message and our team will get back to you promptly.';

  /// Contact form er message ei address e jabe.
  static const String formEmail = 'info@dcvacations.com';

  static const List<ContactBrand> brands = [
    ContactBrand(
      name: 'Diamond Club Vacations',
      logo: ImagesLink.logo,
      lines: [
        ContactLine(
          icon: Icons.mail_outline_rounded,
          label: 'Email',
          value: 'info@dcvacations.com',
          url: 'mailto:info@dcvacations.com',
        ),
        ContactLine(
          icon: Icons.chat_outlined,
          label: 'WhatsApp',
          value: '888-613-4470',
          url: 'https://wa.me/18886134470',
        ),
        ContactLine(
          icon: Icons.phone_outlined,
          label: 'Phone',
          value: '212-927-4000',
          url: 'tel:+12129274000',
        ),
        ContactLine(
          icon: Icons.language_rounded,
          label: 'Website',
          value: 'www.dcvacations.com',
          url: 'https://www.dcvacations.com',
        ),
        ContactLine(
          icon: Icons.location_on_outlined,
          label: 'Office',
          value: '5120 13th Avenue\nBrooklyn, NY 11219',
          url: 'https://maps.google.com/?q=5120+13th+Avenue+Brooklyn+NY+11219',
        ),
        ContactLine(
          icon: Icons.camera_alt_outlined,
          label: 'Instagram',
          value: '@diamondclubpassover',
          url: 'https://www.instagram.com/diamondclubpassover',
        ),
      ],
    ),
    ContactBrand(
      name: 'Guettaway',
      logo: ImagesLink.guettawayLogo,
      lines: [
        ContactLine(
          icon: Icons.chat_outlined,
          label: 'WhatsApp',
          value: '347-699-6120',
          url: 'https://wa.me/13476996120',
        ),
        ContactLine(
          icon: Icons.mail_outline_rounded,
          label: 'Email',
          value: 'info@guettaways.com',
          url: 'mailto:info@guettaways.com',
        ),
        ContactLine(
          icon: Icons.language_rounded,
          label: 'Website',
          value: 'www.guettaways.com',
          url: 'https://www.guettaways.com',
        ),
        ContactLine(
          icon: Icons.camera_alt_outlined,
          label: 'Instagram',
          value: '@guettaway_pesach',
          url: 'https://www.instagram.com/guettaway_pesach',
        ),
      ],
    ),
  ];
}
