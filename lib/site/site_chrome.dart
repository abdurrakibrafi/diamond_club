import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/site/site_theme.dart';
import 'package:diamond_club/site/site_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// The website's header menu and footer. Links depend on the page, using the
/// same rules as the website.

typedef SiteLink = ({String label, String href});

const String _passover = '/offerings/passover-collection-2027';
const String _casa = '/casa-nizuc';
const String _marriott =
    'https://www.marriott.com/en-us/hotels/cunan-casa-nizuc-a-tribute-portfolio-resort/overview/';

enum SiteBrandKind { diamondClub, guettaway, casaNizuc }

/// What the header and footer show for one page.
class SiteChrome {
  SiteChrome(String path, {this.inquire}) : path = path.split('?').first;

  final String path;
  final String? inquire;

  /// Year-round Casa Nizuc section (not the Passover program at the resort).
  bool get _isCasa => path == _casa || path.startsWith('$_casa/');

  /// Passover program slug: `blue`, `diamond-club-reserve` or `guttaway`.
  String? get _program =>
      RegExp(r'/programs/([^/]+)').firstMatch(path)?.group(1) ?? RegExp(r'^/terms/([^/]+)').firstMatch(path)?.group(1);

  bool get _isGuettaway => _program == 'guttaway';

  SiteBrandKind get brand {
    if (_isGuettaway) return SiteBrandKind.guettaway;
    if (_isCasa || path == '/weddings-events') return SiteBrandKind.casaNizuc;
    return SiteBrandKind.diamondClub;
  }

  String get _experiences {
    if (path == '$_passover/programs/blue') return '$path/resorts/casa-nizuc#experiences';
    final resort = RegExp(r'^.*/programs/[^/]+/resorts/[^/]+').firstMatch(path)?.group(0);
    return resort == null ? '/experiences' : '$resort#experiences';
  }

  List<SiteLink> get menu => [
        (label: 'Passover', href: _passover),
        (label: 'Casa Nizuc', href: _casa),
        (label: 'Weddings & Events', href: '/weddings-events'),
        if (_isCasa) ...[
          (label: 'About Casa Nizuc', href: '$_casa/about'),
          (label: 'News Feed', href: '$_casa/news'),
        ] else ...[
          (label: 'Experiences', href: _experiences),
          (label: 'About', href: '/about'),
        ],
      ];

  SiteLink get action {
    if (_isCasa) return (label: 'BOOK YOUR STAY', href: _marriott);
    if (inquire != null) return (label: 'INQUIRE', href: inquire!);
    return (label: 'CONTACT', href: '/contact');
  }

  SiteLink get login => (label: 'LOGIN', href: _isGuettaway ? '/login?brand=guettaway' : '/login');

  List<(String, List<SiteLink>)> get footer => [
        (
          'Explore',
          [
            (label: 'Passover Collection 2027', href: _passover),
            (label: 'Casa Nizuc', href: _casa),
            (label: 'Experiences', href: '/experiences'),
          ]
        ),
        (
          'Events',
          [
            (label: 'Weddings', href: '/weddings-events'),
            (label: 'Private Events', href: '/offerings/private-events'),
            (label: 'Plan Your Stay', href: '/contact'),
          ]
        ),
        (
          'Guest',
          [
            (label: 'About', href: _isCasa ? '$_casa/about' : '/about'),
            (label: 'Contact', href: _isCasa ? '$_casa/contact' : '/contact'),
            if (_program != null) (label: 'Terms & Conditions', href: '/terms/$_program'),
          ]
        ),
      ];

  String get whatsapp => _isGuettaway ? 'https://wa.me/13476996120' : 'https://wa.me/18886134470';

  String get instagram {
    final account = switch (brand) {
      SiteBrandKind.guettaway => 'guettaway_pesach',
      SiteBrandKind.casaNizuc => 'casanizuckosher',
      SiteBrandKind.diamondClub => 'diamondclubpassover',
    };
    return 'https://www.instagram.com/$account';
  }
}

/// Header logo lockup (`.dcv-brand`).
class SiteBrand extends StatelessWidget {
  const SiteBrand(this.kind, {super.key});

  final SiteBrandKind kind;

  static const Color _gold = Color(0xFFB87F23);

  Widget get _divider => Container(
        width: 1.5,
        height: 24,
        margin: const EdgeInsets.symmetric(horizontal: 12),
        color: const Color(0xFFCAA055),
      );

  Widget _name(String title, String sub, {required double size, required Color color, required double subSpacing}) =>
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title,
              style: AppText.serif(size: size, weight: FontWeight.w700, color: color, letterSpacing: size * 0.07, height: 1.1)),
          const SizedBox(height: 4),
          Text(sub,
              style: AppText.sans(size: 7.5, weight: FontWeight.w600, color: _gold, letterSpacing: subSpacing, height: 1.1)),
        ],
      );

  @override
  Widget build(BuildContext context) {
    final row = switch (kind) {
      SiteBrandKind.casaNizuc => [
          const SiteImage('casa_nizuc_logo.webp', height: 42, fit: BoxFit.contain, cacheWidth: null),
          _divider,
          const SiteImage('marriott_bonvoy_logo.webp', height: 28, fit: BoxFit.contain, cacheWidth: null),
        ],
      SiteBrandKind.guettaway => [
          const SiteImage('guettaway_logo.webp', height: 34, fit: BoxFit.contain, cacheWidth: null),
          _divider,
          _name('GUETTAWAY', 'A DIAMOND CLUB PRODUCTION', size: 19, color: const Color(0xFF1C2A5E), subSpacing: 1.2),
        ],
      SiteBrandKind.diamondClub => [
          ClipOval(child: Image.asset(ImagesLink.logo, width: 36, height: 36, fit: BoxFit.contain)),
          _divider,
          _name('DIAMOND CLUB', 'VACATIONS', size: 15, color: const Color(0xFF111111), subSpacing: 2.1),
        ],
    };
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Row(mainAxisSize: MainAxisSize.min, children: row),
    );
  }
}

/// Round "Open menu" button (`.dcv-menu-toggle`), same size as the back button.
class SiteMenuButton extends StatelessWidget {
  const SiteMenuButton({super.key, required this.chrome, required this.onOpen});

  final SiteChrome chrome;
  final void Function(String? href) onOpen;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Open menu',
      child: GestureDetector(
        onTap: () => openSiteMenu(context, chrome, onOpen),
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.6),
            shape: BoxShape.circle,
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 12)],
          ),
          child: const Icon(Icons.menu, color: Color(0xFF2B2B2B), size: 22),
        ),
      ),
    );
  }
}

/// Header with the menu open: white panel under the status bar (`.dcv-mobile-menu`).
void openSiteMenu(BuildContext context, SiteChrome chrome, void Function(String? href) onOpen) {
  showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close menu',
    barrierColor: const Color(0x66000000),
    transitionDuration: const Duration(milliseconds: 220),
    transitionBuilder: (_, a, __, child) => SlideTransition(
      position: Tween(begin: const Offset(0, -1), end: Offset.zero).animate(CurvedAnimation(parent: a, curve: Curves.easeOutCubic)),
      child: child,
    ),
    pageBuilder: (ctx, _, __) {
      void go(String href) {
        Navigator.pop(ctx);
        onOpen(href);
      }

      return Align(
        alignment: Alignment.topCenter,
        child: Material(
          color: Colors.white,
          child: SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => go(chrome.brand == SiteBrandKind.casaNizuc ? _casa : '/'),
                          child: SiteBrand(chrome.brand),
                        ),
                      ),
                      const SizedBox(width: 12),
                      IconButton(
                        onPressed: () => Navigator.pop(ctx),
                        tooltip: 'Close menu',
                        style: IconButton.styleFrom(side: const BorderSide(color: Color(0xFFE7E3DC))),
                        icon: const Icon(Icons.close, size: 22, color: SiteColors.ink),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Divider(height: 1, color: Color(0xFFE7E3DC)),
                  for (final l in chrome.menu)
                    InkWell(
                      onTap: () => go(l.href),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFFF0ECE4)))),
                        child: Text(l.label, style: SiteText.body(size: 15, color: SiteColors.ink)),
                      ),
                    ),
                  const SizedBox(height: 16),
                  GoldButton(label: chrome.action.label, expand: true, onTap: () => go(chrome.action.href)),
                  const SizedBox(height: 12),
                  _GhostButton(label: chrome.login.label, onTap: () => go(chrome.login.href)),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}

/// White pill with a gold outline (`.dcv-btn--ghost`).
class _GhostButton extends StatelessWidget {
  const _GhostButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          height: 46,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: const Color(0xFFB87F23)),
          ),
          child: Text(label, style: SiteText.link(color: const Color(0xFF8A5D12)).copyWith(fontSize: 13, letterSpacing: 0.8)),
        ),
      );
}

/// Website footer (`.dcv-footer`, phone layout).
class SiteFooter extends StatelessWidget {
  const SiteFooter({super.key, required this.chrome, required this.onOpen, this.bottomGap = 0});

  final SiteChrome chrome;
  final void Function(String? href) onOpen;

  /// Extra space so a floating button never covers the last row.
  final double bottomGap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 40),
      padding: EdgeInsets.fromLTRB(24, 44, 24, 44 + bottomGap),
      decoration: const BoxDecoration(
        color: Color(0xFF171717),
        borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (chrome.brand == SiteBrandKind.casaNizuc && chrome.path.startsWith(_casa)) ...[
                Image.asset(ImagesLink.logo, width: 64, height: 64),
                const SizedBox(width: 18),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () => onOpen('/'),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('DIAMOND CLUB', style: SiteText.title(22, color: Colors.white).copyWith(letterSpacing: 1.6)),
                          const SizedBox(height: 4),
                          Text('VACATIONS',
                              style: SiteText.eyebrow(color: Colors.white).copyWith(fontSize: 10, letterSpacing: 3.6)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text('Luxury kosher hospitality, extraordinary destinations and carefully curated experiences.',
                        style: SiteText.body(size: 15, color: const Color(0xFFAAAAAA))),
                  ],
                ),
              ),
            ],
          ),
          for (final (title, links) in chrome.footer) ...[
            const SizedBox(height: 28),
            Text(title, style: SiteText.title(20, color: Colors.white)),
            const SizedBox(height: 4),
            for (final l in links)
              InkWell(
                onTap: () => onOpen(l.href),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Text(l.label, style: SiteText.body(size: 13, color: const Color(0xFFCCCCCC))),
                ),
              ),
          ],
          const SizedBox(height: 28),
          Row(
            children: [
              _social(
                label: 'WhatsApp',
                href: chrome.whatsapp,
                icon: 'assets/icons/whatsapp.svg',
                decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF25D366)),
              ),
              const SizedBox(width: 12),
              _social(
                label: 'Instagram',
                href: chrome.instagram,
                icon: 'assets/icons/instagram.svg',
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                    colors: [Color(0xFFF9CE34), Color(0xFFEE2A7B), Color(0xFF6228D7)],
                    stops: [0, 0.45, 1],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _social({
    required String label,
    required String href,
    required String icon,
    required BoxDecoration decoration,
  }) =>
      Semantics(
        button: true,
        label: label,
        child: GestureDetector(
          onTap: () => onOpen(href),
          child: Container(width: 44, height: 44, decoration: decoration, alignment: Alignment.center, child: SvgPicture.asset(icon, width: 22, height: 22)),
        ),
      );
}
