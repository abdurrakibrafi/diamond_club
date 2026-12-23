import 'dart:convert';
import 'dart:io';

import 'package:diamond_club/site/site_chrome.dart';
import 'package:diamond_club/site/site_extra_blocks.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

/// Header menu, footer, restaurant menus and table booking.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

  final pages = (jsonDecode(File('assets/data/pages.json').readAsStringSync()) as Map).cast<String, dynamic>();

  void phone(WidgetTester tester) {
    tester.view.physicalSize = const Size(1206, 2622);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
  }

  test('every menu and footer link opens a page in the app', () {
    final broken = <String>{};
    for (final path in pages.keys) {
      final c = SiteChrome(path, inquire: (pages[path] as Map)['inquire'] as String?);
      for (final l in [...c.menu, c.action, for (final g in c.footer) ...g.$2]) {
        final key = l.href.split('#').first;
        if (key.startsWith('http') || key.startsWith('/inquire')) continue;
        if (!pages.containsKey(key)) broken.add('$path -> ${l.href}');
      }
    }
    expect(broken, isEmpty);
  });

  test('News Feed is in the Casa Nizuc menu only', () {
    bool news(String p) => SiteChrome(p).menu.any((l) => l.href == '/casa-nizuc/news');
    expect(news('/casa-nizuc'), isTrue);
    expect(news('/'), isFalse);
    expect(pages.containsKey('/casa-nizuc/news'), isTrue);
  });

  testWidgets('header menu opens and reports the tapped link', (tester) async {
    phone(tester);
    String? opened;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(body: SiteMenuButton(chrome: SiteChrome('/casa-nizuc'), onOpen: (h) => opened = h)),
    ));
    await tester.tap(find.byType(SiteMenuButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text('News Feed'));
    await tester.pumpAndSettle();
    expect(opened, '/casa-nizuc/news');
    expect(find.text('News Feed'), findsNothing);
  });

  testWidgets('every restaurant menu tab renders in both languages', (tester) async {
    phone(tester);
    final menus = {
      for (final e in pages.entries)
        if ((e.value as Map)['menu'] != null) e.key: ((e.value as Map)['menu'] as Map).cast<String, dynamic>(),
    };
    expect(menus.keys, contains('/casa-nizuc/shabbat'));
    for (final menu in menus.values) {
      for (final (lang, key) in [('English', 'label'), ('Español', 'labelEs')]) {
        await tester.pumpWidget(MaterialApp(
          key: UniqueKey(),
          home: Builder(builder: (c) => TextButton(onPressed: () => openMenuSheet(c, menu), child: const Text('open'))),
        ));
        await tester.tap(find.text('open'));
        await tester.pumpAndSettle();
        await tester.tap(find.text(lang));
        await tester.pump();
        final tabs = (menu['tabs'] as List).cast<Map>();
        for (var i = 0; i < tabs.length; i++) {
          final label = find.text('${(i + 1).toString().padLeft(2, '0')}  ${tabs[i][key]}', findRichText: true);
          await tester.ensureVisible(label);
          await tester.pumpAndSettle();
          await tester.tap(label);
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull, reason: '${menu['title']} / ${tabs[i][key]}');
        }
      }
    }
  });

  testWidgets('dining page lists restaurants to book', (tester) async {
    phone(tester);
    final venues = ((pages['/casa-nizuc/dining'] as Map)['reserve'] as List).cast<Map<String, dynamic>>();
    String? opened;
    await tester.pumpWidget(MaterialApp(
      home: Builder(
        builder: (c) => TextButton(onPressed: () => openReserveList(c, venues, (h) => opened = h), child: const Text('open')),
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('BOOK YOUR TABLE'), findsNWidgets(5));
    await tester.tap(find.text('BOOK YOUR TABLE').first);
    await tester.pumpAndSettle();
    expect(opened, 'reserve:1561087');
  });
}
