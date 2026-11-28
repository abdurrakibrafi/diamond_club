import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/content_models.dart';
import 'package:diamond_club/feature/navigation/navigation_controller.dart';
import 'package:diamond_club/feature/weddings/weddings_screen.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ExploreController extends GetxController {
  final List<ServiceModel> services = [
    ServiceModel(
      title: 'PASSOVER COLLECTION',
      subtitle: 'Three exceptional Passover experiences. One standard of excellence.',
      image: ImagesLink.servicePassover,
      showLogo: true,
      target: ServiceTarget.passoverEvents,
    ),
    ServiceModel(
      title: 'Casa Nizuc',
      subtitle: 'Year-round luxury kosher hospitality in the heart of Riviera Maya.',
      image: ImagesLink.serviceCasaNizuc,
      bottomCentered: true,
      target: ServiceTarget.casaNizuc,
    ),
    ServiceModel(
      title: 'Weddings & Destination Events',
      subtitle: 'Extraordinary celebrations designed and produced by our expert team.',
      image: ImagesLink.serviceWeddings,
      bottomCentered: true,
      target: ServiceTarget.weddings,
    ),
    ServiceModel(
      title: 'Private Events',
      subtitle: 'Let us create your dream destination event',
      image: ImagesLink.servicePrivate,
      bottomGradientOnly: true,
    ),
  ];

  void onServiceTap(ServiceModel service) {
    switch (service.target) {
      case ServiceTarget.passoverEvents:
      // Events tab (index 1) e switch
        Get.find<NavigationController>().changeTab(1);
        break;

      case ServiceTarget.casaNizuc:
      // Web er /casa-nizuc section (year-round resort: GKDE, Shabbat, ...)
        Get.toNamed(AppRoutes.CASANIZUC);
        break;

      case ServiceTarget.weddings:
      // Weddings & Destination Events details screen
        Get.to(() => const WeddingsScreen());
        break;

      case ServiceTarget.none:
      // Private Events
        _showComingSoon();
        break;
    }
  }

  void _showComingSoon() {
    // Ager snackbar thakle shoriye nei, jate bar bar tap korle jome na jay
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