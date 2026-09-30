import 'package:diamond_club/data/models/event_detail_models.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class ResortDetailsController extends GetxController {
  late final ResortModel resort = Get.arguments as ResortModel;

  void onSectionTap(ImageTile tile) {
    switch (tile.label) {
      case 'Rooms & Suits':
        Get.toNamed(AppRoutes.ROOMSSUITS);
        break;
      case 'Dining':
        Get.toNamed(AppRoutes.DINING);
        break;
      case 'Pools & Beach':
        Get.toNamed(AppRoutes.POOLS);
        break;
      case 'Wellness & Fitness':
        Get.toNamed(AppRoutes.WELLNESS);
        break;
      default:
      // TODO: Spa, Gallery screen
        debugPrint('Tapped: ${tile.label}');
    }
  }
}