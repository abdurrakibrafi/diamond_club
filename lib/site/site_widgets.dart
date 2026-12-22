import 'package:diamond_club/site/site_repository.dart';
import 'package:diamond_club/site/site_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Asset image from assets/images/site, decoded at a bounded width to save memory.
class SiteImage extends StatelessWidget {
  const SiteImage(this.name, {super.key, this.fit = BoxFit.cover, this.height, this.width, this.cacheWidth = 1000});

  final String name;
  final BoxFit fit;
  final double? height;
  final double? width;
  final int? cacheWidth;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      siteImage(name),
      fit: fit,
      height: height,
      width: width,
      cacheWidth: cacheWidth,
      gaplessPlayback: true,
      errorBuilder: (_, __, ___) => Container(color: const Color(0xFFE9E2D3), height: height, width: width),
    );
  }
}

/// Gold gradient pill button (website `.dcv-btn`).
class GoldButton extends StatelessWidget {
  const GoldButton({super.key, required this.label, this.onTap, this.icon, this.expand = false, this.busy = false});

  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  final bool expand;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null && !busy;
    return Opacity(
      opacity: enabled ? 1 : 0.6,
      child: GestureDetector(
        onTap: enabled ? onTap : null,
        child: Container(
          height: 46,
          width: expand ? double.infinity : null,
          padding: const EdgeInsets.symmetric(horizontal: 22),
          decoration: BoxDecoration(
            gradient: SiteColors.goldGradient,
            borderRadius: BorderRadius.circular(999),
            boxShadow: const [BoxShadow(color: Color(0x38AA751F), blurRadius: 18, offset: Offset(0, 8))],
          ),
          child: Row(
            mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (busy)
                const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: SiteColors.ink))
              else if (icon != null)
                Icon(icon, size: 16, color: SiteColors.ink),
              if (busy || icon != null) const SizedBox(width: 8),
              Flexible(
                child: Text(
                  label.toUpperCase(),
                  overflow: TextOverflow.ellipsis,
                  style: SiteText.link(color: const Color(0xFF111111)).copyWith(fontSize: 13, letterSpacing: 0.8),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Renders text with `**bold**` segments (used in modal copy).
class RichParagraph extends StatelessWidget {
  const RichParagraph(this.text, {super.key, this.style});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final base = style ?? SiteText.body();
    final parts = text.split('**');
    return Text.rich(TextSpan(
      children: [
        for (var i = 0; i < parts.length; i++)
          TextSpan(
            text: parts[i],
            style: i.isOdd ? base.copyWith(fontWeight: FontWeight.w700, color: SiteColors.ink) : base,
          ),
      ],
    ));
  }
}

/// Full-screen photo viewer with swipe + pinch zoom (website PhotoGallery lightbox).
void openImageViewer(List<String> images, int index, {String? title}) {
  Get.to(() => _ImageViewer(images: images, initial: index, title: title), fullscreenDialog: true, preventDuplicates: false);
}

class _ImageViewer extends StatefulWidget {
  const _ImageViewer({required this.images, required this.initial, this.title});

  final List<String> images;
  final int initial;
  final String? title;

  @override
  State<_ImageViewer> createState() => _ImageViewerState();
}

class _ImageViewerState extends State<_ImageViewer> {
  late final PageController _ctrl = PageController(initialPage: widget.initial);
  late int _i = widget.initial;
  final Map<int, TransformationController> _zoom = {};
  bool _zoomed = false;

  static const double _minScale = 1;
  static const double _maxScale = 5;
  static const double _step = 1.6;

  TransformationController _zc(int i) => _zoom.putIfAbsent(i, () {
        final c = TransformationController();
        c.addListener(() {
          if (i != _i) return;
          final z = c.value.getMaxScaleOnAxis() > 1.01;
          if (z != _zoomed) setState(() => _zoomed = z);
        });
        return c;
      });

  @override
  void dispose() {
    _ctrl.dispose();
    for (final c in _zoom.values) {
      c.dispose();
    }
    super.dispose();
  }

  /// Scales the current image by [factor] around [focal] (viewport coords; default: screen center).
  void _zoomBy(double factor, {Offset? focal}) {
    final c = _zc(_i);
    final size = MediaQuery.of(context).size;
    final f = focal ?? Offset(size.width / 2, size.height / 2);
    final current = c.value.getMaxScaleOnAxis();
    final target = (current * factor).clamp(_minScale, _maxScale);
    if (target <= _minScale + 0.01) {
      c.value = Matrix4.identity();
      return;
    }
    final scene = c.toScene(f);
    final k = target / current;
    c.value = c.value.clone()
      ..translateByDouble(scene.dx, scene.dy, 0, 1)
      ..scaleByDouble(k, k, 1, 1)
      ..translateByDouble(-scene.dx, -scene.dy, 0, 1);
  }

  void _reset() => _zc(_i).value = Matrix4.identity();

  Offset? _doubleTapAt;

  void _onDoubleTap() {
    if (_zc(_i).value.getMaxScaleOnAxis() > 1.01) {
      _reset();
    } else {
      _zoomBy(2.5, focal: _doubleTapAt);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          PageView.builder(
            controller: _ctrl,
            // Swiping between photos is locked while zoomed so panning works.
            physics: _zoomed ? const NeverScrollableScrollPhysics() : const PageScrollPhysics(),
            itemCount: widget.images.length,
            onPageChanged: (i) {
              _zoom[_i]?.value = Matrix4.identity();
              setState(() {
                _i = i;
                _zoomed = false;
              });
            },
            itemBuilder: (_, i) => GestureDetector(
              onDoubleTapDown: (d) => _doubleTapAt = d.localPosition,
              onDoubleTap: _onDoubleTap,
              child: InteractiveViewer(
                transformationController: _zc(i),
                minScale: _minScale,
                maxScale: _maxScale,
                child: SizedBox.expand(
                  child: SiteImage(widget.images[i], fit: BoxFit.contain, cacheWidth: 2000),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                children: [
                  _ViewerButton(icon: Icons.close, tooltip: 'Close', onTap: Get.back),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      widget.title ?? '',
                      overflow: TextOverflow.ellipsis,
                      style: SiteText.body(color: Colors.white, size: 14),
                    ),
                  ),
                  if (widget.images.length > 1)
                    Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Text('${_i + 1} / ${widget.images.length}',
                          style: SiteText.body(color: Colors.white70, size: 13)),
                    ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _ViewerButton(icon: Icons.zoom_out, tooltip: 'Zoom out', onTap: () => _zoomBy(1 / _step)),
                    const SizedBox(width: 14),
                    _ViewerButton(
                      icon: Icons.fit_screen_outlined,
                      tooltip: 'Reset zoom',
                      onTap: _zoomed ? _reset : null,
                    ),
                    const SizedBox(width: 14),
                    _ViewerButton(icon: Icons.zoom_in, tooltip: 'Zoom in', onTap: () => _zoomBy(_step)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ViewerButton extends StatelessWidget {
  const _ViewerButton({required this.icon, required this.tooltip, this.onTap});

  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: const Color(0x73000000),
        shape: const CircleBorder(side: BorderSide(color: Color(0x40FFFFFF))),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Icon(icon, size: 24, color: onTap == null ? Colors.white38 : Colors.white),
          ),
        ),
      ),
    );
  }
}

/// Detail modal for cards that open "See details →" on the website.
void openDetailModal(BuildContext context, Json modal) {
  final img = modal['img'] as String?;
  final paragraphs = ((modal['paragraphs'] ?? []) as List).cast<String>();
  final bullets = ((modal['bullets'] ?? []) as List).cast<String>();
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) => DraggableScrollableSheet(
      initialChildSize: 0.88,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (ctx, scroll) => Container(
        decoration: const BoxDecoration(
          color: SiteColors.paper,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: ListView(
          controller: scroll,
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(color: SiteColors.border, borderRadius: BorderRadius.circular(2)),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(onPressed: () => Navigator.pop(ctx), icon: const Icon(Icons.close), tooltip: 'Close'),
            ),
            if ((modal['kicker'] ?? '').toString().isNotEmpty) ...[
              Text((modal['kicker'] as String).toUpperCase(), style: SiteText.eyebrow()),
              const SizedBox(height: 8),
            ],
            Text((modal['title'] ?? '') as String, style: SiteText.title(28)),
            if ((modal['subtitle'] ?? '').toString().isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(modal['subtitle'] as String, style: SiteText.body(size: 14)),
            ],
            if (img != null) ...[
              const SizedBox(height: 18),
              if (modal['imgFit'] == 'contain')
                Center(child: SiteImage(img, fit: BoxFit.contain, height: 150, width: 150, cacheWidth: 400))
              else
                ClipRRect(borderRadius: BorderRadius.circular(16), child: SiteImage(img, fit: BoxFit.cover)),
            ],
            const SizedBox(height: 18),
            for (final p in paragraphs)
              Padding(padding: const EdgeInsets.only(bottom: 14), child: RichParagraph(p)),
            for (final b in bullets) BulletRow(b),
            const SizedBox(height: 12),
            Center(child: GoldButton(label: 'Close', onTap: () => Navigator.pop(ctx))),
          ],
        ),
      ),
    ),
  );
}

class BulletRow extends StatelessWidget {
  const BulletRow(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 9, right: 12),
            width: 6,
            height: 6,
            decoration: const BoxDecoration(color: SiteColors.gold, shape: BoxShape.circle),
          ),
          Expanded(child: Text(text, style: SiteText.body(color: SiteColors.ink))),
        ],
      ),
    );
  }
}
