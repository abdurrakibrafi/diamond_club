import 'package:diamond_club/feature/inquire/inquire_screen.dart';
import 'package:diamond_club/feature/navigation/navigation_controller.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:diamond_club/site/site_page_screen.dart';
import 'package:diamond_club/site/site_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

/// Website paths that are tab roots inside the app.
class SitePaths {
  SitePaths._();

  static const String home = '/';
  static const String passover = '/offerings/passover-collection-2027';
  /// Shown in the Events tab: the website's "Weddings & Events" page.
  static const String events = '/weddings-events';
  static const String site = 'https://diamond-club-main.vercel.app';
}

/// Resolves website links (`/path`, `#anchor`, `/path#anchor`, `/inquire?...`,
/// external URLs) to app navigation, mirroring what the website does.
class SiteNavigator {
  SiteNavigator._();

  static final Map<String, void Function(String anchor)> _openPages = {};

  static void register(String path, void Function(String anchor) scrollTo) => _openPages[path] = scrollTo;

  static void unregister(String path, void Function(String anchor) scrollTo) {
    if (_openPages[path] == scrollTo) _openPages.remove(path);
  }

  static String routeName(String path) => 'site:$path';

  static Future<void> open(
    String? href, {
    required String currentPath,
    void Function(String anchor)? scrollTo,
  }) async {
    if (href == null || href.trim().isEmpty) return;
    final h = href.trim();

    if (h.startsWith('#')) {
      scrollTo?.call(h.substring(1));
      return;
    }
    if (h.startsWith('http') || h.startsWith('mailto:') || h.startsWith('tel:')) {
      await launchUrl(Uri.parse(h), mode: LaunchMode.externalApplication);
      return;
    }
    if (h.startsWith('reserve:')) {
      // Table booking on OpenTable (the website embeds the same restaurant's widget).
      final rid = h.substring('reserve:'.length);
      await launchUrl(
        Uri.parse('https://www.opentable.com.mx/restref/client/?rid=$rid&restref=$rid&lang=en-US'),
        mode: LaunchMode.inAppBrowserView,
      );
      return;
    }
    if (h.startsWith('/login')) {
      Get.toNamed(AppRoutes.SIGNIN, arguments: Uri.parse(h).queryParameters['brand']);
      return;
    }
    if (h.startsWith('/inquire')) {
      final q = Uri.parse(h).queryParameters;
      Get.to(() => InquireScreen(destination: q['destination'], resort: q['resort']), preventDuplicates: false);
      return;
    }

    final anchor = h.contains('#') ? h.split('#').last : '';
    final key = SiteRepository.normalize(h);

    if (key == currentPath) {
      if (anchor.isNotEmpty) scrollTo?.call(anchor);
      return;
    }
    if (key == SitePaths.home || key == SitePaths.events) {
      Get.until((r) => r.isFirst);
      Get.find<NavigationController>().changeTab(key == SitePaths.home ? 0 : 1);
      if (anchor.isNotEmpty) _scrollWhenReady(key, anchor);
      return;
    }
    // Already open further down the stack (e.g. "← Back to All Rooms"): go back to it.
    if (_openPages.containsKey(key)) {
      Get.until((r) => r.settings.name == routeName(key) || r.isFirst);
      if (anchor.isNotEmpty) _scrollWhenReady(key, anchor);
      return;
    }
    if (SiteRepository.instance.has(key)) {
      Get.to(
        () => SitePageScreen(path: key, initialAnchor: anchor.isEmpty ? null : anchor),
        routeName: routeName(key),
        preventDuplicates: false,
      );
      return;
    }
    switch (key) {
      case '/contact':
        Get.toNamed(AppRoutes.CONTACT);
        return;
      case '/about':
        Get.toNamed(AppRoutes.ABOUT);
        return;
    }
    showComingSoon();
  }

  static void _scrollWhenReady(String key, String anchor) {
    WidgetsBinding.instance.addPostFrameCallback((_) => _openPages[key]?.call(anchor));
  }

  static void showComingSoon() {
    Get.closeAllSnackbars();
    Get.snackbar(
      'Coming Soon',
      'This section will be available soon.',
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      borderRadius: 12,
      backgroundColor: const Color(0xFF1A1A1A),
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
    );
  }
}
