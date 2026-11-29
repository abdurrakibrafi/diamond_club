import 'dart:io' show Platform;

import 'package:diamond_club/config/app_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

class ShareAppController extends GetxController {
  /// Link to show / share: current platform er store link.
  String get link =>
      Platform.isIOS ? AppLinks.appStoreUrl : AppLinks.playStoreUrl;

  String get message =>
      'Discover luxury kosher hospitality worldwide with the '
      '${AppLinks.appName} app — vacations, Passover, weddings and events.\n\n'
      '$link';

  Future<void> copyLink() async {
    await Clipboard.setData(ClipboardData(text: link));
    Get.snackbar(
      'Link copied',
      'The app link has been copied to your clipboard.',
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
    );
  }

  /// [origin] lagbe iPad e share popover er position er jonno.
  Future<void> share(Rect? origin) async {
    try {
      await SharePlus.instance.share(
        ShareParams(
          text: message,
          subject: AppLinks.appName,
          sharePositionOrigin: origin,
        ),
      );
    } catch (_) {
      Get.snackbar(
        'Share',
        'Could not open the share sheet.',
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
    }
  }
}
