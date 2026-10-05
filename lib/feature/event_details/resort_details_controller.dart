import 'package:diamond_club/data/models/event_detail_models.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:get/get.dart';

class ResortDetailsController extends GetxController {
  late final ResortModel resort = Get.arguments as ResortModel;

  void onSectionTap(ImageTile tile) {
    switch (tile.label) {
      case 'Rooms & Suits':
      // resort.rooms null hole RoomsController default placeholder dekhabe
        Get.toNamed(AppRoutes.ROOMSSUITS, arguments: resort.rooms);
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
      case 'Spa':
        Get.toNamed(AppRoutes.SPA);
        break;
      case 'Gallery':
      case 'Resort Gallery':
        Get.toNamed(AppRoutes.RESORTGALLERY);
        break;
    }
  }
}