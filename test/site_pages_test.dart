import 'dart:convert';
import 'dart:io';

import 'package:diamond_club/site/site_page_screen.dart';
import 'package:diamond_club/site/site_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

/// Renders every website page bundled in assets/data/pages.json and fails on
/// layout/runtime errors or references to images that are not bundled.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

  final pages = (jsonDecode(File('assets/data/pages.json').readAsStringSync()) as Map).cast<String, dynamic>();

  test('every referenced image exists', () {
    final missing = <String>{};
    void walk(dynamic o) {
      if (o is Map) {
        o.values.forEach(walk);
      } else if (o is List) {
        o.forEach(walk);
      } else if (o is String && o.endsWith('.webp') && !o.contains('/')) {
        if (!File('assets/images/site/$o').existsSync()) missing.add(o);
      }
    }

    walk(pages);
    expect(missing, isEmpty);
  });

  testWidgets('every page renders', (tester) async {
    await tester.runAsync(() => SiteRepository.instance.load());
    tester.view.physicalSize = const Size(1206, 2622);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    final failures = <String>[];
    for (final path in pages.keys) {
      final errors = <String>[];
      final old = FlutterError.onError;
      FlutterError.onError = (d) {
        final msg = d.exceptionAsString();
        // Fonts are not bundled in tests (google_fonts runtime fetching is off).
        if (!msg.contains('GoogleFonts') && !msg.contains('google_fonts')) errors.add(msg.split('\n').first);
      };
      await tester.pumpWidget(GetMaterialApp(home: SitePageScreen(path: path)));
      await tester.pump(const Duration(milliseconds: 50));
      expect(SiteRepository.instance.has(path), isTrue, reason: path);
      expect(find.text('Page not found'), findsNothing, reason: path);
      expect(find.byType(Image), findsWidgets, reason: path);
      // scroll through the whole page so every block lays out
      final scrollable = find.byType(Scrollable).first;
      for (var i = 0; i < 40; i++) {
        await tester.drag(scrollable, const Offset(0, -700), warnIfMissed: false);
        await tester.pump(const Duration(milliseconds: 16));
      }
      FlutterError.onError = old;
      final ex = tester.takeException();
      if (ex != null && !ex.toString().contains('GoogleFonts')) errors.add(ex.toString().split('\n').first);
      if (errors.isNotEmpty) failures.add('$path: ${errors.toSet().join(' | ')}');
    }
    expect(failures, isEmpty, reason: failures.join('\n'));
  });
}
