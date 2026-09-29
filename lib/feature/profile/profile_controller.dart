import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileMenuItem {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  ProfileMenuItem({
    required this.icon,
    required this.title,
    required this.onTap,
  });
}

class ProfileController extends GetxController {
  late final List<ProfileMenuItem> menu = [
    ProfileMenuItem(
      icon: Icons.star_border,
      title: 'Rate Us',
      onTap: onRateUs,
    ),
    ProfileMenuItem(
      icon: Icons.ios_share,
      title: 'Share this App',
      onTap: onShareApp,
    ),
    ProfileMenuItem(
      icon: Icons.info_outline,
      title: 'Terms of Services',
      onTap: onTerms,
    ),
    ProfileMenuItem(
      icon: Icons.description_outlined,
      title: 'Privacy Policy',
      onTap: onPrivacy,
    ),
  ];

  void onSignIn() {
    // TODO: login screen e navigate korbo
    // Get.toNamed(AppRoutes.LOGINSCREEN);
  }

  void onRateUs() {
    // TODO: store rating link (url_launcher / in_app_review)
  }

  void onShareApp() {
    // TODO: share_plus add kore share korbo
  }

  void onTerms() {
    // TODO: terms screen ba url_launcher
  }

  void onPrivacy() {
    // TODO: privacy screen ba url_launcher
  }
}