import 'dart:convert';

import 'package:flutter/services.dart';

typedef Json = Map<String, dynamic>;

/// One page of website content, as a list of typed blocks
/// (generated from the website; see assets/data/pages.json).
class SitePage {
  SitePage(this.path, this.title, this.blocks, {this.inquire, this.float, this.menu, this.reserve});

  final String path;
  final String title;
  final List<Json> blocks;

  /// The page header's "INQUIRE" link on the website (`/inquire?...`), if any.
  final String? inquire;

  /// Pinned call-to-action button (website `.dcv-lp-float`), e.g. "Book your GKDE".
  final Json? float;

  /// Restaurant menu shown by "View menu" (website menu modal), if any.
  final Json? menu;

  /// Restaurants listed by the Dining page's "Book your table", if any.
  final List<Json>? reserve;

  /// Best label for the app bar: page title, else hero title / logo alt.
  String get displayTitle {
    if (title.isNotEmpty && title != 'Diamond Club Vacations') return title;
    final hero = blocks.where((b) => b['t'] == 'hero').firstOrNull;
    return (hero?['title'] ?? hero?['logoAlt'] ?? '') as String;
  }
}

class SiteRepository {
  SiteRepository._();

  static final SiteRepository instance = SiteRepository._();

  final Map<String, SitePage> _pages = {};

  Future<void> load() async {
    if (_pages.isNotEmpty) return;
    final raw = await rootBundle.loadString('assets/data/pages.json');
    final data = jsonDecode(raw) as Json;
    data.forEach((path, value) {
      final v = value as Json;
      _pages[path] = SitePage(
        path,
        (v['title'] ?? '') as String,
        (v['blocks'] as List).cast<Json>(),
        inquire: v['inquire'] as String?,
        float: v['float'] as Json?,
        menu: v['menu'] as Json?,
        reserve: (v['reserve'] as List?)?.cast<Json>(),
      );
    });
  }

  /// Path without the `#anchor`; trailing slash removed.
  static String normalize(String href) {
    var p = href.split('#').first;
    if (p.length > 1 && p.endsWith('/')) p = p.substring(0, p.length - 1);
    return p;
  }

  SitePage? page(String href) => _pages[normalize(href)];

  bool has(String href) => _pages.containsKey(normalize(href));
}
