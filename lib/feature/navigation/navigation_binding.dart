import 'package:diamond_club/feature/events/events_controller.dart';
import 'package:diamond_club/feature/explore/explore_controller.dart';
import 'package:diamond_club/feature/navigation/navigation_controller.dart';
import 'package:diamond_club/feature/profile/profile_controller.dart';
import 'package:get/get.dart';

class NavigationBinding extends Bindings {
  @override
  void dependencies() {
    // Permanent: the tabs live as long as the app. Otherwise GetX can tie them to a
    // page opened on top and delete them with it, leaving the tabs and cards dead.
    Get.put<NavigationController>(NavigationController(), permanent: true);
    Get.put<ExploreController>(ExploreController(), permanent: true);
    Get.put<EventsController>(EventsController(), permanent: true);
    Get.put<ProfileController>(ProfileController(), permanent: true);
  }
}