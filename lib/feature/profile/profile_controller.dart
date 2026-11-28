import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileMenuItem {
  final String icon; // svg asset path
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
      icon: ImagesLink.aboutIcon,
      title: 'About Us',
      onTap: onAbout,
    ),
    ProfileMenuItem(
      icon: ImagesLink.starIcon,
      title: 'Rate Us',
      onTap: onRateUs,
    ),
    ProfileMenuItem(
      icon: ImagesLink.shareIcon,
      title: 'Share this App',
      onTap: onShareApp,
    ),
    ProfileMenuItem(
      icon: ImagesLink.termsIcon,
      title: 'Terms of Services',
      onTap: onTerms,
    ),
    ProfileMenuItem(
      icon: ImagesLink.privacyIcon,
      title: 'Privacy Policy',
      onTap: onPrivacy,
    ),
    ProfileMenuItem(
      icon: ImagesLink.contactIcon,
      title: 'Contact Us',
      onTap: onContact,
    ),
  ];

  void onSignIn() => Get.toNamed(AppRoutes.SIGNIN);

  void onAbout() => Get.toNamed(AppRoutes.ABOUT);

  void onRateUs() => Get.toNamed(AppRoutes.RATEUS);

  void onShareApp() => Get.toNamed(AppRoutes.SHAREAPP);

  void onTerms() => Get.toNamed(AppRoutes.TERMS);

  void onPrivacy() => Get.toNamed(AppRoutes.PRIVACY);

  void onContact() => Get.toNamed(AppRoutes.CONTACT);
}