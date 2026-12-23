import 'package:diamond_club/site/site_extra_blocks.dart';
import 'package:diamond_club/site/site_forms.dart';
import 'package:diamond_club/site/site_repository.dart';
import 'package:diamond_club/site/site_theme.dart';
import 'package:diamond_club/site/site_widgets.dart';
import 'package:flutter/material.dart';

/// What a block needs from the page that hosts it.
class BlockHost {
  BlockHost({required this.open, required this.anchorKey, required this.context});

  final void Function(String? href) open;
  final GlobalKey Function(String id) anchorKey;
  final BuildContext context;
}

List<String> _strings(dynamic v) => ((v ?? const []) as List).map((e) => e.toString()).toList();

/// Body blocks (everything except hero / subnav, which the page lays out itself).
Widget buildBlock(Json b, BlockHost host) {
  switch (b['t']) {
    case 'anchor':
      return SizedBox(key: host.anchorKey(b['id'] as String), height: 0, width: double.infinity);
    case 'h':
      return _Heading(level: (b['lvl'] ?? 2) as int, text: b['text'] as String, center: b['center'] == true);
    case 'p':
      return _Paragraph(text: b['text'] as String, style: b['style'] as String?, center: b['center'] == true);
    case 'ul':
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Column(children: [for (final s in _strings(b['items'])) BulletRow(s)]),
      );
    case 'facts':
      return _Facts(items: (b['items'] as List).cast<Json>());
    case 'cards':
      return _Cards(items: (b['items'] as List).cast<Json>(), host: host);
    case 'gallery':
      return _Gallery(images: _strings(b['images']));
    case 'img':
      return _Gallery(images: [b['src'] as String], contain: b['contain'] == true);
    case 'btn':
      final row = _ButtonRow(items: [b], host: host);
      return b['center'] == true ? Center(child: row) : row;
    case 'buttons':
      return _ButtonRow(items: (b['items'] as List).cast<Json>(), host: host);
    case 'chips':
      return _Chips(items: (b['items'] as List).cast<Json>(), host: host);
    case 'photoband':
      return PhotoBand(block: b, host: host);
    case 'offer':
      return OfferBox(block: b);
    case 'prices':
      return PricesGrid(items: (b['items'] as List).cast<Json>());
    case 'faq':
      return FaqList(items: (b['items'] as List).cast<Json>());
    case 'timeline':
      return TimelineList(items: (b['items'] as List).cast<Json>());
    case 'contact':
      return ContactPanel(block: b);
    case 'ou':
      return OuLine(lines: _strings(b['lines']));
    case 'table':
      return SiteTable(block: b);
    case 'tabs':
      return TabsBlock(block: b, host: host);
    case 'shabbat_times':
      return const ShabbatTimes();
    case 'form':
      return ContactFormBlock(
        experience: (b['experience'] ?? 'Diamond Club Vacations') as String,
        program: b['program'] as String?,
        onOpen: host.open,
      );
    case 'booking':
      return BookingBlock(block: b);
    default:
      return const SizedBox.shrink();
  }
}

class _Heading extends StatelessWidget {
  const _Heading({required this.level, required this.text, this.center = false});

  final int level;
  final String text;
  final bool center;

  @override
  Widget build(BuildContext context) {
    final w = _build();
    return center ? SizedBox(width: double.infinity, child: w) : w;
  }

  Widget _build() {
    final align = center ? TextAlign.center : TextAlign.start;
    switch (level) {
      case 1:
      case 2:
        return Padding(
          padding: const EdgeInsets.only(top: 28, bottom: 14),
          child: Text(text, textAlign: align, style: SiteText.title(30)),
        );
      case 3:
        return Padding(
          padding: const EdgeInsets.only(top: 18, bottom: 8),
          child: Text(text, textAlign: align, style: SiteText.title(22)),
        );
      default:
        return Padding(
          padding: const EdgeInsets.only(top: 14, bottom: 6),
          child: Text(text, textAlign: align, style: SiteText.body(size: 16, color: SiteColors.ink, weight: FontWeight.w700)),
        );
    }
  }
}

class _Paragraph extends StatelessWidget {
  const _Paragraph({required this.text, this.style, this.center = false});

  final String text;
  final String? style;
  final bool center;

  @override
  Widget build(BuildContext context) {
    final w = _build();
    return center ? SizedBox(width: double.infinity, child: w) : w;
  }

  Widget _build() {
    final align = center ? TextAlign.center : TextAlign.start;
    switch (style) {
      case 'accent':
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(text, textAlign: align, style: SiteText.title(19, color: SiteColors.gold)),
        );
      case 'eyebrow':
        return Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 6),
          child: Text(text.toUpperCase(), textAlign: align, style: SiteText.eyebrow()),
        );
      case 'lead':
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Text(text, textAlign: align, style: SiteText.body(size: 17, color: SiteColors.ink)),
        );
      case 'fine':
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(text, textAlign: align, style: SiteText.body(size: 12)),
        );
      case 'quote':
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Text(text, textAlign: align, style: SiteText.title(22).copyWith(fontStyle: FontStyle.italic)),
        );
      default:
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(text, textAlign: align, style: SiteText.body()),
        );
    }
  }
}

class _Facts extends StatelessWidget {
  const _Facts({required this.items});

  final List<Json> items;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: LayoutBuilder(builder: (context, c) {
        final w = (c.maxWidth - 10) / 2;
        return Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final f in items)
              Container(
                width: w,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: SiteColors.paper,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: SiteColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if ((f['label'] ?? '').toString().isNotEmpty)
                      Text((f['label'] as String).toUpperCase(),
                          style: SiteText.eyebrow(color: SiteColors.inkSoft).copyWith(fontSize: 10, letterSpacing: 1)),
                    const SizedBox(height: 6),
                    Text((f['value'] ?? '') as String, style: SiteText.title(19)),
                    if ((f['note'] ?? '').toString().isNotEmpty)
                      Text(f['note'] as String, style: SiteText.body(size: 12)),
                  ],
                ),
              ),
          ],
        );
      }),
    );
  }
}

class _Cards extends StatelessWidget {
  const _Cards({required this.items, required this.host});

  final List<Json> items;
  final BlockHost host;

  @override
  Widget build(BuildContext context) {
    // "Discover ..." overview cards jump to sections on the same page: show as a carousel.
    final overview = items.length > 1 && items.every((c) => (c['href'] ?? '').toString().startsWith('#'));
    if (overview) {
      return SizedBox(
        height: 340,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          itemCount: items.length,
          separatorBuilder: (_, __) => const SizedBox(width: 14),
          itemBuilder: (_, i) => SizedBox(width: 250, child: SiteCard(card: items[i], host: host, compact: true)),
        ),
      );
    }
    return Column(
      children: [
        for (final c in items)
          Padding(padding: const EdgeInsets.only(bottom: 16), child: SiteCard(card: c, host: host)),
      ],
    );
  }
}

class SiteCard extends StatelessWidget {
  const SiteCard({super.key, required this.card, required this.host, this.compact = false});

  final Json card;
  final BlockHost host;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final href = card['href'] as String?;
    final modal = card['modal'] as Json?;
    final img = card['img'] as String?;
    final logos = ((card['logos'] ?? const []) as List).cast<Json>();
    final title = (card['title'] ?? '') as String;
    final texts = _strings(card['text']);
    final bullets = _strings(card['bullets']);
    final facts = ((card['facts'] ?? const []) as List).cast<Json>();
    final link = card['link'] as String? ?? (href != null || modal != null ? 'Explore →' : null);
    final action = card['action'] as Json?;
    final tags = _strings(card['tags']);
    final contain = card['imgFit'] == 'contain';
    final icon = switch (card['icon']) {
      'clock' => Icons.schedule,
      'shield' => Icons.verified_user_outlined,
      'pin' => Icons.location_on_outlined,
      null => null,
      _ => Icons.info_outline,
    };

    VoidCallback? onTap;
    if (href != null) {
      onTap = () => host.open(href);
    } else if (modal != null) {
      onTap = () => openDetailModal(context, modal);
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: SiteColors.border),
          boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 18, offset: Offset(0, 8))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (img != null)
              SizedBox(
                height: compact ? 150 : 210,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (contain)
                      ColoredBox(
                        color: SiteColors.paper,
                        child: Padding(padding: const EdgeInsets.all(24), child: SiteImage(img, fit: BoxFit.contain, cacheWidth: 500)),
                      )
                    else
                      SiteImage(img, cacheWidth: 900),
                    if (logos.isNotEmpty) ...[
                      // website .dcv-card-logos: soft radial shade, logos centered on the photo
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            radius: 0.9,
                            colors: [Color(0x9E040F18), Color(0x52040F18), Color(0x1F040F18)],
                            stops: [0, 0.55, 1],
                          ),
                        ),
                      ),
                      Positioned.fill(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              for (var i = 0; i < logos.length; i++) ...[
                                if (i > 0) const SizedBox(width: 18),
                                Flexible(
                                  child: ConstrainedBox(
                                    constraints: BoxConstraints(
                                      maxHeight: logos.length == 1 ? 96 : 60,
                                      maxWidth: logos.length == 1 ? 240 : 160,
                                    ),
                                    child: SiteImage(logos[i]['src'] as String, fit: BoxFit.contain, cacheWidth: 600),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ],
                    if (card['badge'] != null)
                      Positioned(
                        top: 12,
                        left: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(color: SiteColors.paper, borderRadius: BorderRadius.circular(99)),
                          child: Text(card['badge'] as String, style: SiteText.eyebrow().copyWith(fontSize: 10)),
                        ),
                      ),
                  ],
                ),
              ),
            Padding(
              padding: EdgeInsets.all(compact ? 14 : 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (icon != null) ...[
                    Container(
                      width: 42,
                      height: 42,
                      decoration: const BoxDecoration(shape: BoxShape.circle, gradient: SiteColors.goldGradient),
                      child: Icon(icon, size: 20, color: SiteColors.ink),
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (img == null && card['badge'] != null) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(gradient: SiteColors.goldGradient, borderRadius: BorderRadius.circular(99)),
                      child: Text((card['badge'] as String).toUpperCase(), style: SiteText.eyebrow(color: SiteColors.ink).copyWith(fontSize: 10)),
                    ),
                    const SizedBox(height: 10),
                  ],
                  if (card['kicker'] != null) ...[
                    Text((card['kicker'] as String).toUpperCase(), style: SiteText.eyebrow().copyWith(fontSize: 11)),
                    const SizedBox(height: 6),
                  ],
                  Row(
                    children: [
                      if (card['titleLogo'] != null) ...[
                        SiteImage(card['titleLogo'] as String, height: 40, width: 40, fit: BoxFit.contain, cacheWidth: 200),
                        const SizedBox(width: 10),
                      ],
                      Expanded(
                        child: Text(
                          title,
                          maxLines: compact ? 2 : null,
                          overflow: compact ? TextOverflow.ellipsis : null,
                          style: SiteText.title(compact ? 21 : 24),
                        ),
                      ),
                    ],
                  ),
                  if (card['meta'] != null) ...[
                    const SizedBox(height: 6),
                    Text(card['meta'] as String, style: SiteText.body(size: 13)),
                  ],
                  if (card['meta2'] != null) ...[
                    const SizedBox(height: 2),
                    Text(card['meta2'] as String, style: SiteText.body(size: 13, color: SiteColors.ink, weight: FontWeight.w600)),
                  ],
                  if (card['quote'] != null) ...[
                    const SizedBox(height: 6),
                    Text(card['quote'] as String, style: SiteText.title(17, color: SiteColors.gold).copyWith(fontStyle: FontStyle.italic)),
                  ],
                  for (final t in texts)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        t,
                        maxLines: compact ? 2 : null,
                        overflow: compact ? TextOverflow.ellipsis : null,
                        style: SiteText.body(size: 14),
                      ),
                    ),
                  if (bullets.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    for (final b in bullets) b.contains('**') ? _RichBullet(b) : BulletRow(b),
                  ],
                  if (facts.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    for (final f in facts)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text.rich(TextSpan(children: [
                          TextSpan(text: '${f['label']}: ', style: SiteText.body(size: 13, color: SiteColors.ink, weight: FontWeight.w700)),
                          TextSpan(text: '${f['value']}', style: SiteText.body(size: 13)),
                        ])),
                      ),
                  ],
                  if (tags.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        if (card['tagsLabel'] != null)
                          Text((card['tagsLabel'] as String).toUpperCase(), style: SiteText.eyebrow(color: SiteColors.inkSoft).copyWith(fontSize: 10)),
                        for (final t in tags)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: SiteColors.cream,
                              borderRadius: BorderRadius.circular(99),
                              border: Border.all(color: SiteColors.border),
                            ),
                            child: Text(t, style: SiteText.body(size: 12, color: SiteColors.ink, weight: FontWeight.w500)),
                          ),
                      ],
                    ),
                  ],
                  if (card['location'] != null) ...[
                    const SizedBox(height: 10),
                    Text(card['location'] as String, style: SiteText.eyebrow(color: SiteColors.inkSoft).copyWith(fontSize: 11)),
                  ],
                  if (link != null && onTap != null) ...[
                    const SizedBox(height: 12),
                    Text(link, style: SiteText.link()),
                  ],
                  if (action != null) ...[
                    const SizedBox(height: 14),
                    GoldButton(
                      label: action['label'] as String,
                      icon: Icons.north_east,
                      onTap: () => host.open(action['href'] as String?),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RichBullet extends StatelessWidget {
  const _RichBullet(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: RichParagraph(text, style: SiteText.body(size: 14, color: SiteColors.ink)),
      );
}

class _Gallery extends StatelessWidget {
  const _Gallery({required this.images, this.contain = false});

  final List<String> images;
  final bool contain;

  @override
  Widget build(BuildContext context) {
    if (images.isEmpty) return const SizedBox.shrink();
    if (images.length == 1) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: GestureDetector(
          onTap: () => openImageViewer(images, 0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: contain
                ? ColoredBox(color: Colors.white, child: SiteImage(images.first, fit: BoxFit.contain, cacheWidth: 1600))
                : AspectRatio(aspectRatio: 16 / 10, child: SiteImage(images.first)),
          ),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: SizedBox(
        height: 200,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          itemCount: images.length,
          separatorBuilder: (_, __) => const SizedBox(width: 10),
          itemBuilder: (_, i) => GestureDetector(
            onTap: () => openImageViewer(images, i),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: SizedBox(width: 270, child: SiteImage(images[i], cacheWidth: 700)),
            ),
          ),
        ),
      ),
    );
  }
}

class _ButtonRow extends StatelessWidget {
  const _ButtonRow({required this.items, required this.host});

  final List<Json> items;
  final BlockHost host;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Wrap(
        spacing: 12,
        runSpacing: 10,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          for (final b in items)
            if (b['style'] == 'btn' && b['light'] == true)
              LightButton(label: b['label'] as String, onTap: b['href'] == null ? null : () => host.open(b['href'] as String?))
            else if (b['style'] == 'btn')
              GoldButton(
                label: b['label'] as String,
                icon: (b['href'] ?? '') == 'menu:' ? Icons.menu_book_outlined : null,
                // Buttons without a link are inert on the website too (e.g. "Coming soon" items).
                onTap: b['href'] == null ? () {} : () => host.open(b['href'] as String?),
              )
            else
              GestureDetector(
                onTap: () => host.open(b['href'] as String?),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Text(b['label'] as String, style: SiteText.link()),
                ),
              ),
        ],
      ),
    );
  }
}

class _Chips extends StatelessWidget {
  const _Chips({required this.items, required this.host});

  final List<Json> items;
  final BlockHost host;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final c in items)
            GestureDetector(
              onTap: c['href'] == null ? null : () => host.open(c['href'] as String),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: SiteColors.paper,
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(color: c['href'] == null ? SiteColors.border : SiteColors.gold),
                ),
                child: Text(
                  c['href'] == null ? c['label'] as String : '${c['label']} →',
                  style: SiteText.body(size: 13, color: c['href'] == null ? SiteColors.inkSoft : SiteColors.gold, weight: FontWeight.w600),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
