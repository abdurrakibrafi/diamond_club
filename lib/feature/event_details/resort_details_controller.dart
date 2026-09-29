import 'package:diamond_club/data/models/event_detail_models.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class ResortDetailsController extends GetxController {
  late final ResortModel resort = Get.arguments as ResortModel;

  void onSectionTap(ImageTile tile) {
    // TODO: Rooms & Suits / Dining / Spa etc. details screen
    debugPrint('Tapped: ${tile.label}');
  }
}