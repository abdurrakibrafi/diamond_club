import 'dart:io' show Platform;

import 'package:diamond_club/config/app_links.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class RateUsController extends GetxController {
  final RxInt rating = 0.obs;

  String get storeName => Platform.isIOS ? 'App Store' : 'Google Play';

  static const List<String> labels = [
    'Tap a star to rate',
    'We\'re sorry to hear that',
    'Thanks — we\'ll do better',
    'Thanks for your rating',
    'Glad you like it!',
    'We love you too!',
  ];

  String get label => labels[rating.value];

  void setRating(int value) => rating.value = value;

  Future<void> rateOnStore() async {
    final url =
        Platform.isIOS ? AppLinks.appStoreReviewUrl : AppLinks.playStoreUrl;
    try {
      final opened = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
      if (!opened) _fail();
    } catch (_) {
      _fail();
    }
  }

  void _fail() => Get.snackbar(
        'Rate Us',
        'Could not open the $storeName.',
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
}
