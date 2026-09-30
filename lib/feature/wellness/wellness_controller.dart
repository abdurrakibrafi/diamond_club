import 'package:diamond_club/data/amenity_data.dart';
import 'package:diamond_club/data/models/amenity_models.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WellnessController extends GetxController {
  final List<WellnessSection> sections = AmenityData.wellnessSections;

  late final List<GlobalKey> sectionKeys =
  List.generate(sections.length, (_) => GlobalKey());

  final RxInt selectedTab = 0.obs;

  void onTabTap(int index) {
    selectedTab.value = index;
    final context = sectionKeys[index].currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  void onItemTap(WellnessItem item) {
    // TODO: See details screen (design pele baniye dibo)
    debugPrint('Tapped: ${item.title}');
  }
}