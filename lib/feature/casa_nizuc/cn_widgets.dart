import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/feature/casa_nizuc/cn_models.dart';
import 'package:diamond_club/feature/casa_nizuc/cn_proposal_form.dart';
import 'package:diamond_club/widgets/app_image.dart';
import 'package:flutter/material.dart';

/// Ekta CnBlock ke widget e render kore (app er style: serif heading,
/// sans body, DcColors, 16 radius card).
class CnBlockView extends StatelessWidget {
  const CnBlockView(this.block, {super.key});

  final CnBlock block;

  @override
  Widget build(BuildContext context) {
    final b = block;
    return switch (b) {
      CnSection() => _Section(b),
      CnCard() => _Card(b),
      CnPrices() => _Prices(b),
      CnSteps() => _Steps(b),
      CnFeatures() => _Features(b),
      CnBullets() => _Bullets(b),
      CnChips() => _Chips(b),
      CnFacts() => _Facts(b),
      CnQuote() => _Quote(b),
      CnButton() => _Button(b),
      CnImage() => _RoundImage(b.image, height: 200),
      CnGallery() => _Gallery(b),
      CnHolidays() => _Holidays(b),
      CnProposalForm() => const CnProposalFormView(),
    };
  }
}

TextStyle _eyebrowStyle() => AppText.sans(
      size: 12,
      weight: FontWeight.w700,
      color: DcColors.gold,
      letterSpacing: 1.2,
    );

TextStyle _bodyStyle() =>
    AppText.sans(size: 14, color: DcColors.textGrey, height: 1.5);

class _Section extends StatelessWidget {
  const _Section(this.s);
  final CnSection s;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (s.eyebrow != null) ...[
            Text(s.eyebrow!.toUpperCase(), style: _eyebrowStyle()),
            const SizedBox(height: 6),
          ],
          if (s.title != null) ...[
            Text(
              s.title!,
              style: AppText.serif(
                size: 26,
                weight: FontWeight.w700,
                color: DcColors.textDark,
                height: 1.15,
              ),
            ),
            const SizedBox(height: 10),
          ],
          for (final p in s.paragraphs) ...[
            Text(p, style: _bodyStyle()),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

class _RoundImage extends StatelessWidget {
  const _RoundImage(this.image, {required this.height});
  final String image;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: AppImage(image),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill(this.text, {this.dark = true});
  final String text;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: dark ? Colors.black.withValues(alpha: 0.55) : DcColors.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: AppText.sans(
          size: 11,
          weight: FontWeight.w600,
          color: dark ? Colors.white : DcColors.textDark,
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card(this.c);
  final CnCard c;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: c.onTap,
      child: Container(
        decoration: BoxDecoration(
          color: DcColors.surface,
          borderRadius: BorderRadius.circular(16),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 190,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  AppImage(c.image),
                  if (c.badge != null)
                    Positioned(top: 12, left: 12, child: _Pill(c.badge!)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (c.eyebrow != null) ...[
                    Text(c.eyebrow!.toUpperCase(), style: _eyebrowStyle()),
                    const SizedBox(height: 4),
                  ],
                  Text(
                    c.title,
                    style: AppText.serif(
                      size: 22,
                      weight: FontWeight.w700,
                      color: DcColors.textDark,
                      height: 1.15,
                    ),
                  ),
                  if (c.subtitle != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      c.subtitle!,
                      style: AppText.sans(
                        size: 13,
                        weight: FontWeight.w600,
                        color: DcColors.textDark,
                      ),
                    ),
                  ],
                  if (c.body != null) ...[
                    const SizedBox(height: 6),
                    Text(c.body!, style: _bodyStyle()),
                  ],
                  if (c.actionLabel != null && c.onTap != null) ...[
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            c.actionLabel!,
                            style: AppText.sans(
                              size: 14,
                              weight: FontWeight.w700,
                              color: DcColors.primary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(Icons.arrow_forward,
                            size: 16, color: DcColors.primary),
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

class _Prices extends StatelessWidget {
  const _Prices(this.p);
  final CnPrices p;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: DcColors.primary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (p.title != null) ...[
            Text(
              p.title!,
              style: AppText.serif(
                size: 22,
                weight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
          ],
          for (int i = 0; i < p.rows.length; i++) ...[
            if (i > 0)
              Divider(height: 1, color: Colors.white.withValues(alpha: 0.2)),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          p.rows[i].label,
                          style: AppText.sans(
                            size: 14,
                            weight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        if (p.rows[i].note != null)
                          Text(
                            p.rows[i].note!,
                            style: AppText.sans(
                              size: 12,
                              color: Colors.white.withValues(alpha: 0.75),
                            ),
                          ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        p.rows[i].amount,
                        style: AppText.serif(
                          size: 28,
                          weight: FontWeight.w700,
                          color: DcColors.gold,
                        ),
                      ),
                      Text(
                        p.rows[i].unit,
                        style: AppText.sans(
                          size: 11,
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
          if (p.note != null) ...[
            const SizedBox(height: 6),
            Text(
              p.note!,
              style: AppText.sans(
                size: 12,
                color: Colors.white.withValues(alpha: 0.85),
                height: 1.4,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Steps extends StatelessWidget {
  const _Steps(this.s);
  final CnSteps s;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (int i = 0; i < s.items.length; i++)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  width: 24,
                  child: Column(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        margin: const EdgeInsets.only(top: 4),
                        decoration: const BoxDecoration(
                          color: DcColors.gold,
                          shape: BoxShape.circle,
                        ),
                      ),
                      if (i < s.items.length - 1)
                        Expanded(
                          child: Container(width: 2, color: DcColors.divider),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s.items[i].label.toUpperCase(),
                            style: _eyebrowStyle()),
                        const SizedBox(height: 2),
                        Text(
                          s.items[i].title,
                          style: AppText.sans(
                            size: 16,
                            weight: FontWeight.w700,
                            color: DcColors.textDark,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(s.items[i].body, style: _bodyStyle()),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _Features extends StatelessWidget {
  const _Features(this.f);
  final CnFeatures f;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (int i = 0; i < f.items.length; i++) ...[
          if (i > 0) const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: DcColors.surface,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (f.items[i].tag != null) ...[
                  Text(f.items[i].tag!.toUpperCase(), style: _eyebrowStyle()),
                  const SizedBox(height: 4),
                ],
                Text(
                  f.items[i].title,
                  style: AppText.sans(
                    size: 16,
                    weight: FontWeight.w700,
                    color: DcColors.textDark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(f.items[i].body, style: _bodyStyle()),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _Bullets extends StatelessWidget {
  const _Bullets(this.b);
  final CnBullets b;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: DcColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (b.title != null) ...[
            Text(
              b.title!,
              style: AppText.sans(
                size: 16,
                weight: FontWeight.w700,
                color: DcColors.textDark,
              ),
            ),
            const SizedBox(height: 10),
          ],
          for (final item in b.items)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 1),
                    child: Icon(Icons.check_circle,
                        size: 18, color: DcColors.gold),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item,
                      style: AppText.sans(
                        size: 14,
                        color: DcColors.textDark,
                        height: 1.4,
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

class _Chips extends StatelessWidget {
  const _Chips(this.c);
  final CnChips c;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [for (final t in c.items) _Pill(t, dark: false)],
    );
  }
}

class _Facts extends StatelessWidget {
  const _Facts(this.f);
  final CnFacts f;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: DcColors.divider),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          for (int i = 0; i < f.pairs.length; i++) ...[
            if (i > 0) const Divider(height: 1, color: DcColors.divider),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(
                      f.pairs[i].$1,
                      style: AppText.sans(
                        size: 13,
                        weight: FontWeight.w700,
                        color: DcColors.textDark,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 3,
                    child: Text(
                      f.pairs[i].$2,
                      style: AppText.sans(size: 13, color: DcColors.textGrey),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Quote extends StatelessWidget {
  const _Quote(this.q);
  final CnQuote q;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        q.text,
        textAlign: TextAlign.center,
        style: AppText.serif(
          size: 22,
          weight: FontWeight.w600,
          color: DcColors.primary,
          height: 1.3,
        ),
      ),
    );
  }
}

class _Button extends StatelessWidget {
  const _Button(this.b);
  final CnButton b;

  @override
  Widget build(BuildContext context) {
    final label = Text(
      b.label,
      textAlign: TextAlign.center,
      // AppText default color white, outlined button e primary lagbe
      style: AppText.sans(
        size: 14,
        weight: FontWeight.w700,
        color: b.outlined ? DcColors.primary : Colors.white,
      ),
    );
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: b.outlined
          ? OutlinedButton(
              onPressed: b.onTap,
              style: OutlinedButton.styleFrom(
                foregroundColor: DcColors.primary,
                side: const BorderSide(color: DcColors.primary),
                shape: const StadiumBorder(),
              ),
              child: label,
            )
          : ElevatedButton(
              onPressed: b.onTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: DcColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: const StadiumBorder(),
              ),
              child: label,
            ),
    );
  }
}

class _Gallery extends StatelessWidget {
  const _Gallery(this.g);
  final CnGallery g;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: g.images.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, i) => ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: SizedBox(width: 220, child: AppImage(g.images[i])),
        ),
      ),
    );
  }
}

/// Calendar: filter pill + 2 column grid
class _Holidays extends StatefulWidget {
  const _Holidays(this.h);
  final CnHolidays h;

  @override
  State<_Holidays> createState() => _HolidaysState();
}

class _HolidaysState extends State<_Holidays> {
  static const _filters = ['All', 'Jewish', 'American', 'School Breaks'];
  String _selected = 'All';

  @override
  Widget build(BuildContext context) {
    final items = _selected == 'All'
        ? widget.h.items
        : widget.h.items.where((e) => e.category == _selected).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final f in _filters)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () => setState(() => _selected = f),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: f == _selected
                            ? DcColors.primary
                            : DcColors.surface,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        f,
                        style: AppText.sans(
                          size: 13,
                          weight: FontWeight.w600,
                          color: f == _selected
                              ? Colors.white
                              : DcColors.textDark,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.82,
          ),
          itemBuilder: (_, i) => ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              fit: StackFit.expand,
              children: [
                AppImage(items[i].image),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Color(0xB3000000)],
                      stops: [0.45, 1],
                    ),
                  ),
                ),
                Positioned(
                  left: 12,
                  right: 12,
                  bottom: 12,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        items[i].title,
                        style: AppText.serif(
                          size: 20,
                          weight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        items[i].date,
                        style: AppText.sans(size: 12, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
