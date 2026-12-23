import 'dart:convert';

import 'package:diamond_club/site/site_blocks.dart';
import 'package:diamond_club/site/site_repository.dart';
import 'package:diamond_club/site/site_theme.dart';
import 'package:diamond_club/site/site_widgets.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

/// Website components used by the Casa Nizuc, Weddings and Contact pages.

List<String> _strings(dynamic v) => ((v ?? const []) as List).map((e) => e.toString()).toList();

/// Full-width photo with overlaid copy and buttons (`.dcv-lp-photoband`).
class PhotoBand extends StatelessWidget {
  const PhotoBand({super.key, required this.block, required this.host});

  final Json block;
  final BlockHost host;

  @override
  Widget build(BuildContext context) {
    final actions = ((block['actions'] ?? const []) as List).cast<Json>();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 18),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          children: [
            Positioned.fill(child: SiteImage(block['img'] as String, cacheWidth: 1200)),
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0x59000000), Color(0xB3000000)],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 56, 22, 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (block['kicker'] != null) ...[
                    Text((block['kicker'] as String).toUpperCase(),
                        textAlign: TextAlign.center, style: SiteText.eyebrow(color: SiteColors.goldLight)),
                    const SizedBox(height: 10),
                  ],
                  if (block['title'] != null)
                    Text(block['title'] as String,
                        textAlign: TextAlign.center, style: SiteText.title(28, color: Colors.white)),
                  for (final t in _strings(block['text']))
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(t, textAlign: TextAlign.center, style: SiteText.body(size: 14, color: Colors.white)),
                    ),
                  if (actions.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        for (final a in actions)
                          a['light'] == true
                              ? LightButton(label: a['label'] as String, onTap: () => host.open(a['href'] as String?))
                              : GoldButton(label: a['label'] as String, onTap: () => host.open(a['href'] as String?)),
                      ],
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

/// White outlined pill (website `.dcv-btn--light`).
class LightButton extends StatelessWidget {
  const LightButton({super.key, required this.label, this.onTap, this.icon});

  final String label;
  final VoidCallback? onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 46,
        padding: const EdgeInsets.symmetric(horizontal: 22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: SiteColors.gold),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[Icon(icon, size: 16, color: SiteColors.ink), const SizedBox(width: 8)],
            Flexible(
              child: Text(label.toUpperCase(),
                  overflow: TextOverflow.ellipsis,
                  style: SiteText.link(color: const Color(0xFF111111)).copyWith(fontSize: 13, letterSpacing: 0.8)),
            ),
          ],
        ),
      ),
    );
  }
}

/// "Soft Opening Special" banner (`.dcv-lp-offer`).
class OfferBox extends StatelessWidget {
  const OfferBox({super.key, required this.block});

  final Json block;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: SiteColors.ink,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text((block['kicker'] as String).toUpperCase(), style: SiteText.eyebrow(color: SiteColors.goldLight)),
                const SizedBox(height: 6),
                Text(block['title'] as String, style: SiteText.title(24, color: Colors.white)),
                const SizedBox(height: 6),
                Text(block['text'] as String, style: SiteText.body(size: 13, color: Colors.white70)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 78,
            height: 78,
            decoration: const BoxDecoration(shape: BoxShape.circle, gradient: SiteColors.goldGradient),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(block['badge'] as String, style: SiteText.title(24)),
                Text((block['badgeSub'] as String).toUpperCase(),
                    style: SiteText.eyebrow(color: SiteColors.ink).copyWith(fontSize: 10)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Price cards (`.dcv-lp-prices`).
class PricesGrid extends StatelessWidget {
  const PricesGrid({super.key, required this.items});

  final List<Json> items;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        children: [
          for (final p in items)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: SiteColors.border),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text((p['label'] as String).toUpperCase(), style: SiteText.eyebrow()),
                        const SizedBox(height: 4),
                        Text(p['note'] as String, style: SiteText.body(size: 13)),
                      ],
                    ),
                  ),
                  if ((p['was'] ?? '').toString().isNotEmpty) ...[
                    Text(p['was'] as String,
                        style: SiteText.body(size: 14).copyWith(decoration: TextDecoration.lineThrough)),
                    const SizedBox(width: 10),
                  ],
                  Text(p['price'] as String, style: SiteText.title(28)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Expandable questions (website `.dcv-lp-faq` details list).
class FaqList extends StatelessWidget {
  const FaqList({super.key, required this.items});

  final List<Json> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: SiteColors.border),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: Column(
          children: [
            for (var i = 0; i < items.length; i++) ...[
              if (i > 0) const Divider(height: 1, color: SiteColors.border),
              ExpansionTile(
                tilePadding: const EdgeInsets.symmetric(horizontal: 16),
                childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                iconColor: SiteColors.gold,
                collapsedIconColor: SiteColors.gold,
                expandedAlignment: Alignment.centerLeft,
                title: Text(items[i]['q'] as String,
                    style: SiteText.body(size: 15, color: SiteColors.ink, weight: FontWeight.w600)),
                children: [Text(items[i]['a'] as String, style: SiteText.body(size: 14))],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// "Your Shabbat at Casa Nizuc" steps (`ol.dcv-lp-weekend`).
class TimelineList extends StatelessWidget {
  const TimelineList({super.key, required this.items});

  final List<Json> items;

  static const _icons = [
    Icons.key_outlined,
    Icons.local_fire_department_outlined,
    Icons.restaurant_outlined,
    Icons.wb_sunny_outlined,
    Icons.dinner_dining_outlined,
    Icons.nights_stay_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Column(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(shape: BoxShape.circle, gradient: SiteColors.goldGradient),
                        child: Icon(_icons[i % _icons.length], size: 20, color: SiteColors.ink),
                      ),
                      if (i < items.length - 1) Expanded(child: Container(width: 1.5, color: SiteColors.border)),
                    ],
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text((items[i]['kicker'] as String).toUpperCase(), style: SiteText.eyebrow().copyWith(fontSize: 11)),
                          const SizedBox(height: 4),
                          Text(items[i]['title'] as String, style: SiteText.title(20)),
                          const SizedBox(height: 4),
                          Text(items[i]['text'] as String, style: SiteText.body(size: 14)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Email / WhatsApp / phone / address rows + Instagram pills (`.dcv-contact-panel`).
class ContactPanel extends StatelessWidget {
  const ContactPanel({super.key, required this.block});

  final Json block;

  static IconData _icon(String k) => switch (k) {
        'mail' => Icons.mail_outline,
        'whatsapp' => Icons.chat_outlined,
        'phone' => Icons.phone_outlined,
        'pin' => Icons.location_on_outlined,
        _ => Icons.language,
      };

  Future<void> _launch(String href) => launchUrl(Uri.parse(href), mode: LaunchMode.externalApplication);

  @override
  Widget build(BuildContext context) {
    final items = ((block['items'] ?? const []) as List).cast<Json>();
    final social = ((block['social'] ?? const []) as List).cast<Json>();
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: SiteColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final it in items)
            InkWell(
              onTap: () => _launch(it['href'] as String),
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: it['icon'] == 'whatsapp' ? const Color(0xFF25D366) : null,
                        gradient: it['icon'] == 'whatsapp' ? null : SiteColors.goldGradient,
                      ),
                      child: Icon(_icon(it['icon'] as String), size: 19,
                          color: it['icon'] == 'whatsapp' ? Colors.white : SiteColors.ink),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (final l in _strings(it['lines']))
                            Text(l, style: SiteText.body(size: 15, color: SiteColors.ink, weight: FontWeight.w500)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (social.isNotEmpty) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final s in social)
                  GestureDetector(
                    onTap: () => _launch(s['href'] as String),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: SiteColors.paper,
                        borderRadius: BorderRadius.circular(99),
                        border: Border.all(color: SiteColors.gold),
                      ),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        const Icon(Icons.camera_alt_outlined, size: 16, color: SiteColors.gold),
                        const SizedBox(width: 6),
                        Text(s['label'] as String,
                            style: SiteText.body(size: 13, color: SiteColors.gold, weight: FontWeight.w600)),
                      ]),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// "Glatt Kosher • Chalav Yisroel / Under the strict kosher supervision of the OU" line;
/// the last line opens the supervision modal, like the website.
class OuLine extends StatelessWidget {
  const OuLine({super.key, required this.lines});

  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Center(
        child: Column(
          children: [
            for (var i = 0; i < lines.length; i++)
              if (i < lines.length - 1)
                Text(lines[i], textAlign: TextAlign.center, style: SiteText.title(18, color: SiteColors.gold))
              else
                GestureDetector(
                  onTap: () => openOuModal(context),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      lines[i],
                      textAlign: TextAlign.center,
                      style: SiteText.body(size: 14, color: SiteColors.ink, weight: FontWeight.w600).copyWith(
                        decoration: TextDecoration.underline,
                        decorationColor: SiteColors.gold,
                      ),
                    ),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}

void openOuModal(BuildContext context) => openDetailModal(context, {
      'kicker': 'CASA NIZUC · KOSHER DINING',
      'title': 'Kosher Supervision',
      'subtitle': 'Under the strict supervision of the Orthodox Union (OU)',
      'img': 'casa_nizuc_ou_logo.webp',
      'imgFit': 'contain',
      'paragraphs': ['Glatt Kosher (Beit Yosef) · Chalav Yisroel'],
    });

/// Capacity chart (`table.dcv-wedding-table`), scrolls sideways.
class SiteTable extends StatelessWidget {
  const SiteTable({super.key, required this.block});

  final Json block;

  @override
  Widget build(BuildContext context) {
    final head = _strings(block['head']);
    final rows = ((block['rows'] ?? const []) as List).cast<Json>();
    Widget cell(String t, {bool bold = false, double w = 82, Color? color}) => Container(
          width: w,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          child: Text(t,
              style: SiteText.body(size: 13, color: color ?? SiteColors.ink, weight: bold ? FontWeight.w700 : FontWeight.w400)),
        );
    final widths = [for (var i = 0; i < head.length; i++) i == 0 ? 190.0 : (i == 1 ? 110.0 : 82.0)];
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: SiteColors.border),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              color: SiteColors.ink,
              child: Row(children: [
                for (var i = 0; i < head.length; i++) cell(head[i], bold: true, w: widths[i], color: SiteColors.goldLight),
              ]),
            ),
            for (final r in rows)
              if (r['section'] != null)
                Container(
                  width: widths.fold<double>(0, (a, b) => a + b),
                  color: const Color(0xFFFCFAF5),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: Text((r['section'] as String).toUpperCase(), style: SiteText.eyebrow().copyWith(fontSize: 11)),
                )
              else
                Container(
                  decoration: BoxDecoration(
                    color: r['hl'] == true ? const Color(0xFFFBF1DD) : null,
                    border: const Border(top: BorderSide(color: Color(0xFFEEE7DC))),
                  ),
                  child: Row(children: [
                    for (var i = 0; i < head.length; i++)
                      cell(i < _strings(r['cells']).length ? _strings(r['cells'])[i] : '',
                          bold: i == 0, w: widths[i], color: i == 1 ? SiteColors.inkSoft : null),
                  ]),
                ),
          ],
        ),
      ),
    );
  }
}

/// Tab strip switching between groups of blocks (`.dcv-gallery-tabs`).
class TabsBlock extends StatefulWidget {
  const TabsBlock({super.key, required this.block, required this.host});

  final Json block;
  final BlockHost host;

  @override
  State<TabsBlock> createState() => _TabsBlockState();
}

class _TabsBlockState extends State<TabsBlock> {
  int _i = 0;

  @override
  Widget build(BuildContext context) {
    final tabs = (widget.block['tabs'] as List).cast<Json>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          child: Row(
            children: [
              for (var i = 0; i < tabs.length; i++)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () => setState(() => _i = i),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                      decoration: BoxDecoration(
                        gradient: i == _i ? SiteColors.goldGradient : null,
                        color: i == _i ? null : Colors.white,
                        borderRadius: BorderRadius.circular(99),
                        border: Border.all(color: i == _i ? SiteColors.gold : SiteColors.border),
                      ),
                      child: Text(tabs[i]['label'] as String,
                          style: SiteText.body(size: 13, color: SiteColors.ink, weight: FontWeight.w600)),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        for (final b in (tabs[_i]['blocks'] as List).cast<Json>()) buildBlock(b, widget.host),
      ],
    );
  }
}

/// "This week at Casa Nizuc" candle lighting / havdalah times, from Hebcal like the website.
class ShabbatTimes extends StatefulWidget {
  const ShabbatTimes({super.key});

  @override
  State<ShabbatTimes> createState() => _ShabbatTimesState();
}

class _ShabbatTimesState extends State<ShabbatTimes> {
  String _parsha = 'Loading...';
  String _dates = '';
  String _start = '--:--';
  String _end = '--:--';

  static const _monthsLong = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December',
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  String _iso(DateTime d) => '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  String _time(String iso) {
    // Hebcal returns local Cancun time with offset, e.g. 2026-12-25T17:21:00-05:00.
    final m = RegExp(r'T(\d{2}):(\d{2})').firstMatch(iso);
    if (m == null) return 'Unavailable';
    final h = int.parse(m.group(1)!);
    final min = m.group(2)!;
    return '${h % 12 == 0 ? 12 : h % 12}:$min ${h < 12 ? 'AM' : 'PM'}';
  }

  Future<void> _load() async {
    // This week's Friday/Saturday in Cancun (UTC-5, no DST).
    final now = DateTime.now().toUtc().subtract(const Duration(hours: 5));
    final today = DateTime.utc(now.year, now.month, now.day);
    final saturday = today.add(Duration(days: (6 - today.weekday % 7)));
    final friday = saturday.subtract(const Duration(days: 1));
    final fri = _iso(friday), sat = _iso(saturday);
    try {
      final res = await http
          .get(Uri.parse('https://www.hebcal.com/shabbat?cfg=json&geonameid=3531673&b=18&M=on&lg=ashkenazi&leyning=off&dt=$fri'))
          .timeout(const Duration(seconds: 12));
      if (res.statusCode != 200) throw 'Hebcal unavailable';
      final items = ((jsonDecode(res.body) as Map)['items'] as List).cast<Map>();
      Map? find(String cat, String date) =>
          items.where((e) => e['category'] == cat && (e['date'] as String).startsWith(date)).firstOrNull;
      final p = find('parashat', sat), c = find('candles', fri), h = find('havdalah', sat);
      if (!mounted) return;
      setState(() {
        _parsha = p == null
            ? 'Shabbos / Yom Tov'
            : (p['title'] as String).replaceFirst(RegExp(r'^(Parashat|Parashas|Parshat|Parshas)\s+'), 'Parshas ');
        _dates = friday.month == saturday.month
            ? '${_monthsLong[friday.month - 1]} ${friday.day} – ${saturday.day}, ${saturday.year}'
            : '${_monthsLong[friday.month - 1]} ${friday.day} – ${_monthsLong[saturday.month - 1]} ${saturday.day}, ${saturday.year}';
        _start = c == null ? 'Unavailable' : _time(c['date'] as String);
        _end = h == null ? 'Unavailable' : _time(h['date'] as String);
      });
    } catch (_) {
      if (mounted) {
        setState(() {
          _parsha = 'Shabbos Times';
          _start = _end = 'Unavailable';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget col(String label, String value, String day) => Expanded(
          child: Column(
            children: [
              Text(label.toUpperCase(), style: SiteText.eyebrow(color: SiteColors.goldLight).copyWith(fontSize: 11)),
              const SizedBox(height: 6),
              Text(value, style: SiteText.title(26, color: Colors.white)),
              Text(day, style: SiteText.body(size: 12, color: Colors.white70)),
            ],
          ),
        );
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 16),
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 18),
      decoration: BoxDecoration(color: SiteColors.ink, borderRadius: BorderRadius.circular(22)),
      child: Column(
        children: [
          Text('THIS WEEK AT CASA NIZUC', style: SiteText.eyebrow(color: SiteColors.goldLight)),
          const SizedBox(height: 8),
          Text(_parsha, textAlign: TextAlign.center, style: SiteText.title(28, color: Colors.white)),
          if (_dates.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(_dates, style: SiteText.body(size: 13, color: Colors.white70)),
          ],
          const SizedBox(height: 18),
          Row(children: [col('Shabbos Starts', _start, 'Friday'), col('Shabbos Ends', _end, 'Saturday')]),
          const SizedBox(height: 16),
          Text('Cancun, Mexico', style: SiteText.body(size: 13, color: Colors.white)),
          GestureDetector(
            onTap: () => launchUrl(Uri.parse('https://www.hebcal.com/'), mode: LaunchMode.externalApplication),
            child: Text('Powered by Hebcal',
                style: SiteText.body(size: 12, color: SiteColors.goldLight).copyWith(decoration: TextDecoration.underline)),
          ),
        ],
      ),
    );
  }
}

/// "Book your table" on the Dining page: pick a restaurant (website reservations list).
void openReserveList(BuildContext context, List<Json> venues, void Function(String? href) onOpen) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: SiteColors.paper,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    builder: (ctx) => SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(20, 10, 20, 24 + MediaQuery.of(ctx).padding.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(onPressed: () => Navigator.pop(ctx), icon: const Icon(Icons.close), tooltip: 'Close'),
          ),
          Text('RESERVATIONS', style: SiteText.eyebrow()),
          const SizedBox(height: 6),
          Text('Book your table', textAlign: TextAlign.center, style: SiteText.title(28)),
          const SizedBox(height: 4),
          Text('Choose a restaurant.', style: SiteText.body(size: 14)),
          const SizedBox(height: 12),
          for (final v in venues)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: SiteImage(v['img'] as String, width: 84, height: 96, cacheWidth: 400),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(v['title'] as String, style: SiteText.title(20)),
                        Text(v['concept'] as String, style: SiteText.body(size: 13)),
                        const SizedBox(height: 8),
                        GoldButton(
                          label: 'Book your table',
                          onTap: () {
                            Navigator.pop(ctx);
                            onOpen(v['href'] as String);
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    ),
  );
}

/// Restaurant menu with section tabs and an English / Español switch (website menu modal).
void openMenuSheet(BuildContext context, Json menu) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) => DraggableScrollableSheet(
      initialChildSize: 0.92,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (ctx, scroll) => _MenuSheet(menu: menu, scroll: scroll),
    ),
  );
}

class _MenuSheet extends StatefulWidget {
  const _MenuSheet({required this.menu, required this.scroll});

  final Json menu;
  final ScrollController scroll;

  @override
  State<_MenuSheet> createState() => _MenuSheetState();
}

class _MenuSheetState extends State<_MenuSheet> {
  int _tab = 0;
  bool _es = false;

  String _t(Json o, String key) {
    final es = o['${key}Es'];
    return (_es && es != null ? es : o[key] ?? '').toString();
  }

  @override
  Widget build(BuildContext context) {
    final m = widget.menu;
    final tabs = (m['tabs'] as List).cast<Json>();
    final tab = tabs[_tab];
    return Container(
      decoration: const BoxDecoration(
        color: SiteColors.paper,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: ListView(
        controller: widget.scroll,
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 36),
        children: [
          Row(
            children: [
              Expanded(child: Text(m['title'] as String, style: SiteText.title(30))),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
                tooltip: _es ? 'Cerrar menú' : 'Close menu',
              ),
            ],
          ),
          Text(_t(m, 'subtitle'), style: SiteText.body(size: 14)),
          const SizedBox(height: 12),
          Row(
            children: [
              for (final lang in const [(false, 'English'), (true, 'Español')])
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () => setState(() => _es = lang.$1),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(
                        color: _es == lang.$1 ? SiteColors.ink : Colors.white,
                        borderRadius: BorderRadius.circular(99),
                        border: Border.all(color: _es == lang.$1 ? SiteColors.ink : SiteColors.border),
                      ),
                      child: Text(lang.$2,
                          style: SiteText.body(size: 13, color: _es == lang.$1 ? Colors.white : SiteColors.ink, weight: FontWeight.w600)),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (var i = 0; i < tabs.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: GestureDetector(
                      onTap: () => setState(() => _tab = i),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          gradient: i == _tab ? SiteColors.goldGradient : null,
                          color: i == _tab ? null : Colors.white,
                          borderRadius: BorderRadius.circular(99),
                          border: Border.all(color: i == _tab ? SiteColors.gold : SiteColors.border),
                        ),
                        child: Text.rich(TextSpan(children: [
                          TextSpan(text: '${(i + 1).toString().padLeft(2, '0')}  ', style: SiteText.body(size: 11, color: SiteColors.inkSoft)),
                          TextSpan(text: _t(tabs[i], 'label'), style: SiteText.body(size: 13, color: SiteColors.ink, weight: FontWeight.w600)),
                        ])),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Center(
            child: Column(
              children: [
                Text(((m['wordmark'] ?? (m['title'] as String).toUpperCase())).toString(),
                    style: SiteText.title(26).copyWith(letterSpacing: 4)),
                Text(_es ? 'en Casa Nizuc' : 'at Casa Nizuc', style: SiteText.body(size: 13)),
                if (m['kicker'] != null) ...[
                  const SizedBox(height: 6),
                  Text(_t(m, 'kicker').toUpperCase(), textAlign: TextAlign.center, style: SiteText.eyebrow().copyWith(fontSize: 11)),
                ],
              ],
            ),
          ),
          for (final sec in (tab['sections'] as List).cast<Json>()) ...[
            const SizedBox(height: 22),
            Text(_t(sec, 'title'), textAlign: TextAlign.center, style: SiteText.title(22)),
            Center(child: Container(width: 46, height: 2, margin: const EdgeInsets.symmetric(vertical: 10), color: SiteColors.gold)),
            if (sec['intro'] != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(_t(sec, 'intro'), textAlign: TextAlign.center, style: SiteText.body(size: 13)),
              ),
            if (sec['compact'] == true)
              // website .dcv-menu-items--compact: centered white pills
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final it in ((sec['items'] ?? const []) as List).cast<Json>())
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 11),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: const Color(0x80A8842C)),
                      ),
                      child: Text(
                        [_t(it, 'name'), if (it['price'] != null) it['price']].join('  '),
                        textAlign: TextAlign.center,
                        style: SiteText.title(17),
                      ),
                    ),
                ],
              )
            else
              for (final it in ((sec['items'] ?? const []) as List).cast<Json>())
                Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: Text(_t(it, 'name'), style: SiteText.body(size: 15, color: SiteColors.ink, weight: FontWeight.w700))),
                          if (it['price'] != null)
                            Text(it['price'] as String, style: SiteText.body(size: 14, color: SiteColors.gold, weight: FontWeight.w700)),
                        ],
                      ),
                      if (it['text'] != null)
                        Text.rich(TextSpan(style: SiteText.body(size: 13), children: [
                          TextSpan(text: _t(it, 'text')),
                          if (it['sup'] != null)
                            TextSpan(text: ' Sup. ${it['sup']}', style: SiteText.body(size: 13, color: SiteColors.gold, weight: FontWeight.w600)),
                        ])),
                      if (it['tag'] != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(_t(it, 'tag'), style: SiteText.body(size: 12, color: SiteColors.gold).copyWith(fontStyle: FontStyle.italic)),
                        ),
                    ],
                  ),
                ),
          ],
          if (m['priceNote'] != null) ...[
            const SizedBox(height: 10),
            Text(_t(m, 'priceNote'), textAlign: TextAlign.center, style: SiteText.body(size: 12)),
          ],
          const SizedBox(height: 16),
          Text(_es ? 'Bajo la estricta supervisión de la Orthodox Union (OU)' : 'Under the strict supervision of the Orthodox Union (OU)',
              textAlign: TextAlign.center, style: SiteText.body(size: 12, color: SiteColors.ink, weight: FontWeight.w600)),
          if (m['footer'] != null)
            Text(m['footer'] as String, textAlign: TextAlign.center, style: SiteText.body(size: 12)),
        ],
      ),
    );
  }
}
