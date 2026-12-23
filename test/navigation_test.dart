import 'package:diamond_club/app/my_app.dart';
import 'package:diamond_club/feature/explore/explore_controller.dart';
import 'package:diamond_club/feature/navigation/navigation_controller.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:diamond_club/site/site_chrome.dart';
import 'package:diamond_club/site/site_navigator.dart';
import 'package:diamond_club/site/site_page_screen.dart';
import 'package:diamond_club/site/site_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

/// Real taps through the whole app: home cards, bottom tabs, menu and "home" links.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

  /// Layout is covered by site_pages_test; the test font is wider than the real one.
  void expectNoError(WidgetTester tester, String reason) {
    final e = tester.takeException();
    if (e != null && !e.toString().contains('overflowed')) fail('$reason: $e');
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> launch(WidgetTester tester, {bool waitForSplash = true}) async {
    tester.view.physicalSize = const Size(1206, 2622);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    addTearDown(Get.reset);
    await tester.runAsync(SiteRepository.instance.load);
    await tester.pumpWidget(const MyApp());
    if (waitForSplash) {
      for (var i = 0; i < 100; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }
    expectNoError(tester, 'launch');
  }

  Future<void> tab(WidgetTester tester, String label, int index) async {
    await tester.tap(find.text(label).last);
    await settle(tester);
    expectNoError(tester, 'tab $label');
    expect(Get.find<NavigationController>().currentIndex.value, index);
    expect(tester.widget<IndexedStack>(find.byType(IndexedStack).first).index, index, reason: 'tab $label shown');
  }

  Future<void> checkTabsAndCards(WidgetTester tester) async {
    await tab(tester, 'Events', 1);
    await tab(tester, 'Profile', 2);
    await tab(tester, 'Explore', 0);
    for (final s in Get.find<ExploreController>().services) {
      if (s.href == SitePaths.events) continue;
      Get.find<ExploreController>().onServiceTap(s);
      await settle(tester);
      expectNoError(tester, '${s.href}');
      expect(find.byType(SitePageScreen), findsOneWidget, reason: s.href);
      Get.back();
      await settle(tester);
    }
  }

  testWidgets('tabs and cards work after launch', (tester) async {
    await launch(tester);
    await checkTabsAndCards(tester);
  });

  testWidgets('tabs and cards work after going home from nested pages', (tester) async {
    await launch(tester);
    for (final p in ['/casa-nizuc', '/casa-nizuc/dining', '/casa-nizuc/restaurants/ashan', '/login', '/about']) {
      SiteNavigator.open(p, currentPath: '');
      await settle(tester);
    }
    SiteNavigator.open('/', currentPath: 'x');
    await settle(tester);
    await checkTabsAndCards(tester);
  });

  testWidgets('tabs and cards work after using the header menu', (tester) async {
    await launch(tester);
    await tester.tap(find.byType(SiteMenuButton).first);
    await settle(tester);
    await tester.tap(find.text('Casa Nizuc').last);
    await settle(tester);
    expect(find.byType(SitePageScreen), findsOneWidget);
    await tester.tap(find.byType(SiteMenuButton).last);
    await settle(tester);
    await tester.tap(find.text('Weddings & Events').last);
    await settle(tester);
    expect(Get.find<NavigationController>().currentIndex.value, 1);
    await checkTabsAndCards(tester);
  });

  // GetX ties a controller to the route on top when it is first used, and deletes it with that route.
  testWidgets('tabs and cards work when a page opened before the tabs were drawn', (tester) async {
    await launch(tester, waitForSplash: false);
    Get.offAllNamed(AppRoutes.NAVIGATIONBAR);
    SiteNavigator.open('/casa-nizuc/news', currentPath: 'x');
    await settle(tester);
    expect(find.byType(SitePageScreen), findsOneWidget);
    Get.back();
    await settle(tester);
    await checkTabsAndCards(tester);
  });

  testWidgets('clock is white on the hero and dark once it has scrolled away', (tester) async {
    await launch(tester);
    tester.view.padding = const FakeViewPadding(top: 186);
    await settle(tester);

    Future<void> check(String name) async {
      final list = find.byType(Scrollable).hitTestable().first;
      expect(SystemChrome.latestStyle?.statusBarBrightness, Brightness.dark, reason: '$name top');
      await tester.drag(list, const Offset(0, -700));
      await settle(tester);
      expect(SystemChrome.latestStyle?.statusBarBrightness, Brightness.light, reason: '$name scrolled');
      await tester.drag(list, const Offset(0, 1500));
      await settle(tester);
      expect(SystemChrome.latestStyle?.statusBarBrightness, Brightness.dark, reason: '$name back at top');
      expectNoError(tester, name);
    }

    await check('home');
    SiteNavigator.open('/casa-nizuc/news', currentPath: '');
    await settle(tester);
    await check('news');
  });
}
