import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/widgets/app_back_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// About Us: web er /about page er moto (mobile layout).
/// https://diamond-club-main.vercel.app/about
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  // Web er CSS theke (.dcv-kicker, .dcv-highlights svg, .dcv-overview-main p)
  static const Color _kickerGold = Color(0xFFE5C16D);
  static const Color _iconGold = Color(0xFFB87F23);
  static const Color _ink = Color(0xFF171717);
  static const Color _text = Color(0xFF333333);

  static const List<String> _highlights = [
    'Now in our 14th year',
    'Based in New York',
    'Five-star hospitality',
    'Elevated cuisine & meticulous kashrut',
  ];

  /// (bold heading, paragraph). Heading null = shudhu paragraph.
  static const List<(String?, String)> _body = [
    (
      null,
      'Now in our 14th year, Diamond Club Vacations creates world-class kosher travel experiences at the finest resorts. Based in New York, we partner with leading luxury hotel brands to deliver five-star hospitality, elevated cuisine and meticulous kashrut, so our guests never have to choose between luxury and observance.',
    ),
    ('What We Do', ''),
    (
      'The Passover Collection',
      "Fully kosher Passover programs at some of the world's most celebrated resorts, including St. Regis, Edition, Waldorf Astoria, Park Hyatt and Casa Nizuc. Each program combines exceptional dining, inspiring Seders, renowned speakers and entertainment, children's programming and seamless travel, including group flights and transfers.",
    ),
    (
      'Casa Nizuc, Year-Round Kosher Resort',
      'Our flagship Caribbean destination in Cancún. At Casa Nizuc Resort & Spa, a Tribute Portfolio Hotel by Marriott, Diamond Club operates the entire kosher food and beverage program, open all year. Guests enjoy five dedicated kosher dining venues, from a glatt kosher steakhouse and panoramic Mediterranean dining to a Chalav Yisroel dairy kitchen and an adults-only rooftop lounge.',
    ),
    (
      'Caribbean Destination Weddings',
      'Celebrate on the Caribbean coast with a fully kosher wedding. With our team running the kitchens and venues at Casa Nizuc, we handle every detail from the chuppah to the final dance, including catering, guest accommodations and travel.',
    ),
    (
      'Caribbean Private Events',
      'Bar and Bat Mitzvahs, family reunions, milestone celebrations and corporate retreats, all fully kosher and fully managed by our in-house team in the Caribbean.',
    ),
    (
      'Hotel Consulting',
      'We help luxury hotels enter the kosher market. Drawing on 14 years of operating experience, we advise on kosher F&B operations, kitchen design, supervision, program buyouts and guest experience.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            // Web er .dcv-wrap:before: dan dike halka gold glow
            Positioned(
              top: 460,
              right: -120,
              child: Container(
                width: 280,
                height: 280,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [Color(0x1AD8AF59), Color(0x00D8AF59)],
                    stops: [0, 0.68],
                  ),
                ),
              ),
            ),
            ListView(
              padding: EdgeInsets.zero,
              children: [
                _hero(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 28, 22, 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final h in _highlights) _highlight(h),
                      const SizedBox(height: 14),
                      Text(
                        'Luxury, without compromise.',
                        style: AppText.serif(
                          size: 30,
                          weight: FontWeight.w600,
                          color: _ink,
                          height: 1.15,
                        ),
                      ),
                      const SizedBox(height: 18),
                      for (final b in _body) ..._bodyItem(b.$1, b.$2),
                      _bodyItem('Our Promise', '').first,
                      _promise(),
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
    );
  }

  /// Web .dcv-hero: 420px, niche 30px round, dark gradient, center text
  Widget _hero() {
    const shadow = [
      Shadow(color: Color(0xB3000000), blurRadius: 18, offset: Offset(0, 2)),
    ];
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
      child: SizedBox(
        height: 420,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(ImagesLink.aboutHero, fit: BoxFit.cover),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0x47040F18),
                    Color(0x5C040F18),
                    Color(0x94040F18),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(width: 36, height: 1, color: _kickerGold),
                      const SizedBox(width: 14),
                      Flexible(
                        child: Text(
                          'DIAMOND CLUB VACATIONS',
                          textAlign: TextAlign.center,
                          style: AppText.sans(
                            size: 12,
                            weight: FontWeight.w700,
                            color: _kickerGold,
                            letterSpacing: 3,
                          ).copyWith(shadows: shadow),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Container(width: 36, height: 1, color: _kickerGold),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'DIAMOND CLUB VACATIONS',
                    textAlign: TextAlign.center,
                    style: AppText.serif(
                      size: 36,
                      weight: FontWeight.w500,
                      height: 1.08,
                    ).copyWith(shadows: shadow),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Luxury, without compromise.',
                    textAlign: TextAlign.center,
                    style: AppText.serif(size: 20, weight: FontWeight.w400)
                        .copyWith(fontStyle: FontStyle.italic, shadows: shadow),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _highlight(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.keyboard_double_arrow_right,
            size: 22,
            color: _iconGold,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: AppText.sans(size: 16, color: _ink, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  TextStyle get _pStyle => AppText.sans(size: 16, color: _text, height: 1.75);

  List<Widget> _bodyItem(String? heading, String text) => [
        if (heading != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: Text(
              heading,
              style: _pStyle.copyWith(fontWeight: FontWeight.w700, color: _ink),
            ),
          ),
        if (text.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: Text(text, style: _pStyle),
          ),
      ];

  /// Shesh line e "Diamond." bold (web er moto)
  Widget _promise() {
    return Text.rich(
      TextSpan(
        style: _pStyle,
        children: [
          const TextSpan(
            text:
                'Every detail matters. Every guest is family. Every experience is built to the standard our name represents: ',
          ),
          TextSpan(
            text: 'Diamond.',
            style: _pStyle.copyWith(fontWeight: FontWeight.w700, color: _ink),
          ),
        ],
      ),
    );
  }
}
