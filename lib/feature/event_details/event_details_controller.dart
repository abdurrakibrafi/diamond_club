import 'package:diamond_club/data/event_catalog.dart';
import 'package:diamond_club/data/models/content_models.dart';
import 'package:diamond_club/data/models/event_detail_models.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class EventDetailsController extends GetxController {
  late final EventDetailModel event;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    event = EventCatalog.forProgram(args is ProgramModel ? args : null);
  }

  void onSeeDetails() => Get.toNamed(AppRoutes.EVENTEXPERIENCES);

  void onResortTap(ResortModel resort) {
    Get.toNamed(AppRoutes.RESORTDETAILS, arguments: resort);
  }

  void onTileTap(ImageTile tile) {
    switch (tile.label) {
      case 'Entertainment':
        Get.toNamed(AppRoutes.ENTERTAINMENT);
        break;
      case 'Kids Program':
        Get.toNamed(AppRoutes.KIDSPROGRAM);
        break;
      case 'Scholars':
        Get.toNamed(AppRoutes.SCHOLARS);
        break;
      case 'Spa':
        Get.toNamed(AppRoutes.SPA);
        break;
      case 'Attractions':
        Get.toNamed(AppRoutes.ATTRACTIONS);
        break;
      default:
      // TODO: Our Chefs / Chefs, Kosher Supervision
        debugPrint('Tapped: ${tile.label}');
    }
  }
}