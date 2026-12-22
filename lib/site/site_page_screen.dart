import 'package:diamond_club/site/site_blocks.dart';
import 'package:diamond_club/site/site_extra_blocks.dart';
import 'package:diamond_club/site/site_forms.dart';
import 'package:diamond_club/site/site_navigator.dart';
import 'package:diamond_club/site/site_repository.dart';
import 'package:diamond_club/site/site_theme.dart';
import 'package:diamond_club/site/site_widgets.dart';
import 'package:diamond_club/widgets/app_back_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

/// Pushed route for any website page (programs, resorts, rooms, dining, ...).
class SitePageScreen extends StatelessWidget {
  const SitePageScreen({super.key, required this.path, this.initialAnchor});

  final String path;
  final String? initialAnchor;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SiteColors.cream,
      body: SitePageView(key: ValueKey(path), path: path, initialAnchor: initialAnchor, showBack: true),
    );
  }
}

/// Renders a website page from assets/data/pages.json. Also used directly as a tab body.
class SitePageView extends StatefulWidget {
  const SitePageView({super.key, required this.path, this.initialAnchor, this.showBack = false});

  final String path;
  final String? initialAnchor;
  final bool showBack;

  @override
  State<SitePageView> createState() => _SitePageViewState();
}

class _SitePageViewState extends State<SitePageView> {
  static const double _subnavHeight = 54;

  final ScrollController _scroll = ScrollController();
  final Map<String, GlobalKey> _anchors = {};
  late final SitePage? _page = SiteRepository.instance.page(widget.path);

  @override
  void initState() {
    super.initState();
    SiteNavigator.register(widget.path, scrollToAnchor);
    if (widget.initialAnchor != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => scrollToAnchor(widget.initialAnchor!, animate: false));
    }
  }

  @override
  void dispose() {
    SiteNavigator.unregister(widget.path, scrollToAnchor);
    _scroll.dispose();
    super.dispose();
  }

  GlobalKey _anchorKey(String id) => _anchors.putIfAbsent(id, () => GlobalKey(debugLabel: id));

  bool get _hasSubnav => _page?.blocks.any((b) => b['t'] == 'subnav') ?? false;

  void scrollToAnchor(String id, {bool animate = true}) {
    final ctx = _anchors[id]?.currentContext;
    if (ctx == null || !_scroll.hasClients) return;
    final box = ctx.findRenderObject();
    if (box == null) return;
    final viewport = RenderAbstractViewport.of(box);
    final pinned = MediaQuery.of(context).padding.top + (_hasSubnav ? _subnavHeight : 0);
    final target = (viewport.getOffsetToReveal(box, 0).offset - pinned - 8).clamp(
      0.0,
      _scroll.position.maxScrollExtent,
    );
    if (animate) {
      _scroll.animateTo(target, duration: const Duration(milliseconds: 450), curve: Curves.easeInOutCubic);
    } else {
      _scroll.jumpTo(target);
    }
  }

  void _open(String? href) {
    if (href == 'menu:') {
      final menu = _page?.menu;
      if (menu != null) openMenuSheet(context, menu);
      return;
    }
    if (href == 'proposal:') return openProposalForm(context);
    SiteNavigator.open(href, currentPath: widget.path, scrollTo: scrollToAnchor);
  }

  @override
  Widget build(BuildContext context) {
    final page = _page;
    if (page == null) {
      return Center(child: Text('Page not found', style: SiteText.body()));
    }
    final host = BlockHost(open: _open, anchorKey: _anchorKey, context: context);
    final hero = page.blocks.where((b) => b['t'] == 'hero').firstOrNull;
    final subnav = page.blocks.where((b) => b['t'] == 'subnav').firstOrNull;
    final body = page.blocks.where((b) => b['t'] != 'hero' && b['t'] != 'subnav').toList();
    final top = MediaQuery.of(context).padding.top;

    final inquire = page.inquire;
    final float = page.float;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Stack(
        children: [
          _buildScroll(page, host, hero, subnav, body, top, bottomGap: inquire != null || float != null ? 84 : 40),
          if (float != null)
            Positioned(
              left: 16,
              right: 16,
              bottom: 16,
              child: SafeArea(
                top: false,
                child: Center(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(99),
                      boxShadow: const [BoxShadow(color: Color(0x40000000), blurRadius: 16, offset: Offset(0, 6))],
                    ),
                    child: GoldButton(
                      label: float['label'] as String,
                      icon: Icons.event_available_outlined,
                      onTap: () => _open(float['href'] as String?),
                    ),
                  ),
                ),
              ),
            ),
          if (inquire != null)
            Positioned(
              right: 16,
              bottom: 16,
              child: SafeArea(
                top: false,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(99),
                    boxShadow: const [BoxShadow(color: Color(0x40000000), blurRadius: 16, offset: Offset(0, 6))],
                  ),
                  child: GoldButton(label: 'INQUIRE', icon: Icons.mail_outline, onTap: () => _open(inquire)),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildScroll(
    SitePage page,
    BlockHost host,
    Json? hero,
    Json? subnav,
    List<Json> body,
    double top, {
    required double bottomGap,
  }) {
    return CustomScrollView(
      controller: _scroll,
      slivers: [
        if (hero != null)
          // Collapses to a cream status-bar strip so content never scrolls under the clock.
          SliverAppBar(
            pinned: true,
            automaticallyImplyLeading: false,
            toolbarHeight: 0,
            expandedHeight: SiteHero.height - top,
            backgroundColor: SiteColors.cream,
            surfaceTintColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle.light,
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.pin,
              background: SiteHero(hero: hero, showBack: widget.showBack, onOpen: _open),
            ),
          )
        else
          SliverToBoxAdapter(
            child: _PlainHeader(title: page.displayTitle, showBack: widget.showBack),
          ),
        if (subnav != null)
          SliverPersistentHeader(
            pinned: true,
            delegate: _SubnavDelegate(
              items: (subnav['items'] as List).cast<Json>(),
              topInset: hero != null ? 0 : top,
              height: _subnavHeight,
              onOpen: _open,
            ),
          ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(20, 8, 20, bottomGap),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [for (final b in body) buildBlock(b, host)],
            ),
          ),
        ),
      ],
    );
  }
}

class SiteHero extends StatelessWidget {
  const SiteHero({super.key, required this.hero, required this.showBack, required this.onOpen});

  final Json hero;
  final bool showBack;
  final void Function(String? href) onOpen;

  static const double height = 460;

  @override
  Widget build(BuildContext context) {
    final img = hero['img'] as String?;
    final logo = hero['logo'] as String?;
    final lines = ((hero['lines'] ?? const []) as List).cast<String>();
    final actions = ((hero['actions'] ?? const []) as List).cast<Json>();
    final title = hero['title'] as String?;

    return SizedBox(
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (img != null) SiteImage(img, cacheWidth: 1280) else const ColoredBox(color: SiteColors.ink),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x80000000), Color(0x33000000), Color(0xB3000000)],
                stops: [0, 0.45, 1],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(24, MediaQuery.of(context).padding.top + 24, 24, 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (logo != null) ...[
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 240, maxHeight: 76),
                    child: SiteImage(logo, fit: BoxFit.contain, cacheWidth: 600),
                  ),
                  const SizedBox(height: 14),
                ],
                if (hero['kicker'] != null) ...[
                  Text(
                    (hero['kicker'] as String).toUpperCase(),
                    textAlign: TextAlign.center,
                    style: SiteText.eyebrow(color: SiteColors.goldLight),
                  ),
                  const SizedBox(height: 10),
                ],
                if (title != null)
                  Text(
                    title.toUpperCase(),
                    textAlign: TextAlign.center,
                    style: SiteText.title(34, color: Colors.white).copyWith(
                      fontWeight: FontWeight.w500,
                      shadows: const [Shadow(color: Color(0x99000000), blurRadius: 14)],
                    ),
                  ),
                if (hero['sub'] != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    hero['sub'] as String,
                    textAlign: TextAlign.center,
                    style: SiteText.body(size: 15, color: Colors.white),
                  ),
                ],
                for (final l in lines)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      l,
                      textAlign: TextAlign.center,
                      style: SiteText.body(size: 13, color: Colors.white70),
                    ),
                  ),
                if (actions.isNotEmpty) ...[
                  const SizedBox(height: 18),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    alignment: WrapAlignment.center,
                    children: [
                      for (final a in actions)
                        if (a['style'] == 'light')
                          LightButton(
                            label: a['label'] as String,
                            icon: a['href'] == 'menu:' ? Icons.menu_book_outlined : null,
                            onTap: () => onOpen(a['href'] as String?),
                          )
                        else
                          GoldButton(
                            label: a['label'] as String,
                            icon: (a['href'] ?? '').toString().endsWith('.pdf') ? Icons.menu_book_outlined : null,
                            onTap: () => onOpen(a['href'] as String?),
                          ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          if (showBack)
            Positioned(
              top: MediaQuery.of(context).padding.top + 8,
              left: 16,
              child: AppBackButton(onTap: Get.back),
            ),
        ],
      ),
    );
  }
}

class _PlainHeader extends StatelessWidget {
  const _PlainHeader({required this.title, required this.showBack});

  final String title;
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, MediaQuery.of(context).padding.top + 8, 20, 8),
      child: Row(
        children: [
          if (showBack) ...[const AppBackButton(), const SizedBox(width: 12)],
          Expanded(child: Text(title, style: SiteText.title(26))),
        ],
      ),
    );
  }
}

class _SubnavDelegate extends SliverPersistentHeaderDelegate {
  _SubnavDelegate({required this.items, required this.topInset, required this.height, required this.onOpen});

  final List<Json> items;
  final double topInset;
  final double height;
  final void Function(String? href) onOpen;

  @override
  double get minExtent => height + topInset;

  @override
  double get maxExtent => height + topInset;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      padding: EdgeInsets.only(top: topInset),
      decoration: const BoxDecoration(
        color: SiteColors.paper,
        border: Border(bottom: BorderSide(color: SiteColors.border)),
        boxShadow: [BoxShadow(color: Color(0x1416140F), blurRadius: 16, offset: Offset(0, 6))],
      ),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 4),
        itemBuilder: (_, i) {
          final it = items[i];
          final on = it['on'] == true;
          return TextButton(
            onPressed: () => onOpen(it['href'] as String?),
            style: TextButton.styleFrom(
              foregroundColor: on ? SiteColors.gold : SiteColors.ink,
              padding: const EdgeInsets.symmetric(horizontal: 12),
            ),
            child: Text(
              it['label'] as String,
              style: SiteText.body(
                size: 14,
                color: on ? SiteColors.gold : SiteColors.ink,
                weight: on ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _SubnavDelegate old) => old.items != items || old.topInset != topInset;
}
