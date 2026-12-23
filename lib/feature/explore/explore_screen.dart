import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/feature/explore/explore_controller.dart';
import 'package:diamond_club/site/site_chrome.dart';
import 'package:diamond_club/site/site_navigator.dart';
import 'package:diamond_club/site/site_theme.dart';
import 'package:diamond_club/site/site_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

/// Website home page (diamond-club-main.vercel.app/).
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final ExploreController controller = Get.find();
  final ScrollController _scroll = ScrollController();

  /// Hero scrolled away: show a cream strip and dark icons behind the clock, like the other pages.
  bool _pastHero = false;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      final past = _scroll.offset >= _HomeHero.height - MediaQuery.of(context).padding.top;
      if (past != _pastHero) setState(() => _pastHero = past);
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  static final SiteChrome _chrome = SiteChrome(SitePaths.home);

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: _pastHero ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: SiteColors.cream,
        body: Stack(children: [
          ListView(
            controller: _scroll,
            padding: EdgeInsets.zero,
            children: [
              Stack(
                children: [
                  const _HomeHero(),
                  Positioned(
                    top: MediaQuery.of(context).padding.top + 8,
                    right: 16,
                    child: SiteMenuButton(chrome: _chrome, onOpen: controller.open),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
                child: Column(
                  children: [
                    for (final s in controller.services)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: _ServiceCard(service: s, onTap: () => controller.onServiceTap(s)),
                      ),
                  ],
                ),
              ),
              const _Welcome(),
              SiteFooter(chrome: _chrome, onOpen: controller.open),
            ],
          ),
          if (_pastHero)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: MediaQuery.of(context).padding.top,
              child: const ColoredBox(color: SiteColors.cream),
            ),
        ]),
      ),
    );
  }
}

class _HomeHero extends StatelessWidget {
  const _HomeHero();

  static const double height = 480;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const SiteImage('home_hero_image.webp', cacheWidth: 1280),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x66000000), Color(0x33000000), Color(0xA6000000)],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(ImagesLink.logo, width: 96, height: 96),
                const SizedBox(height: 18),
                Text(
                  'LUXURY KOSHER HOSPITALITY WORLDWIDE',
                  textAlign: TextAlign.center,
                  style: SiteText.title(34, color: Colors.white).copyWith(
                    fontWeight: FontWeight.w500,
                    shadows: const [Shadow(color: Color(0x99000000), blurRadius: 14)],
                  ),
                ),
                const SizedBox(height: 10),
                Text('Vacations. Passover. Weddings. Events.',
                    textAlign: TextAlign.center, style: SiteText.body(size: 16, color: Colors.white)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({required this.service, required this.onTap});

  final HomeService service;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: SizedBox(
          height: 230,
          child: Stack(
            fit: StackFit.expand,
            children: [
              SiteImage(service.image, cacheWidth: 1000),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0x26000000), Color(0xB3000000)],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (service.showLogo) ...[
                      Image.asset(ImagesLink.logo, width: 64, height: 64),
                      const SizedBox(height: 12),
                    ],
                    Text(service.title,
                        textAlign: TextAlign.center, style: SiteText.title(26, color: Colors.white)),
                    const SizedBox(height: 6),
                    Text(service.subtitle,
                        textAlign: TextAlign.center, style: SiteText.body(size: 14, color: Colors.white)),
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

class _Welcome extends StatelessWidget {
  const _Welcome();

  static const _features = [
    ['Luxury', 'Accommodations & Amenities', Icons.king_bed_outlined],
    ['Exceptional', 'Dining & Entertainment', Icons.restaurant_outlined],
    ['Family-Oriented', 'Programs', Icons.family_restroom_outlined],
    ['Unforgettable', 'Experiences', Icons.auto_awesome_outlined],
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.fromLTRB(20, 36, 20, 40),
      color: Colors.white,
      child: Column(
        children: [
          Text('WELCOME TO', style: SiteText.eyebrow()),
          const SizedBox(height: 8),
          Text('Diamond Club Vacations', textAlign: TextAlign.center, style: SiteText.title(32)),
          const SizedBox(height: 14),
          Text(
            'A one-of-a-kind Pesach experience in extraordinary destinations, combining luxury accommodations, '
            'exceptional dining, family programming and unforgettable experiences.',
            textAlign: TextAlign.center,
            style: SiteText.body(),
          ),
          const SizedBox(height: 26),
          LayoutBuilder(builder: (context, c) {
            final w = (c.maxWidth - 12) / 2;
            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final f in _features)
                  Container(
                    width: w,
                    padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
                    decoration: BoxDecoration(
                      color: SiteColors.cream,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: SiteColors.border),
                    ),
                    child: Column(
                      children: [
                        Icon(f[2] as IconData, color: SiteColors.gold, size: 28),
                        const SizedBox(height: 10),
                        Text(f[0] as String, style: SiteText.title(20)),
                        const SizedBox(height: 2),
                        Text(f[1] as String, textAlign: TextAlign.center, style: SiteText.body(size: 13)),
                      ],
                    ),
                  ),
              ],
            );
          }),
        ],
      ),
    );
  }
}
