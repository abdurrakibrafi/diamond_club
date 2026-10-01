import 'package:diamond_club/data/models/people_places_models.dart';
import 'package:diamond_club/data/people_places_data.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Screen 1: Scholars list
class ScholarsController extends GetxController {
  final List<ScholarItem> items = PeoplePlacesData.scholars;

  void onItemTap(int index) {
    Get.toNamed(
      AppRoutes.SCHOLARDETAILS,
      arguments: {'items': items, 'index': index},
    );
  }
}

/// Screen 2: Scholars Details (swipe kora card)
class ScholarDetailsController extends GetxController {
  late final List<ScholarItem> items;
  late final PageController pageController;
  final RxInt current = 0.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>;
    items = args['items'] as List<ScholarItem>;
    current.value = args['index'] as int;
    pageController = PageController(
      initialPage: current.value,
      viewportFraction: 0.88,
    );
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  void onPageChanged(int index) => current.value = index;
}