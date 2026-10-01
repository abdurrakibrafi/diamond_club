import 'package:diamond_club/data/experience_data.dart';
import 'package:diamond_club/data/models/experience_models.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:get/get.dart';

/// Screen 1: Kids Program list
class KidsProgramController extends GetxController {
  final List<KidsProgramItem> items = ExperienceData.kidsPrograms;

  void onItemTap(KidsProgramItem item) {
    Get.toNamed(AppRoutes.KIDSDETAILS, arguments: item);
  }
}

/// Screen 2: Day Camp / Babysitting details
class KidsDetailsController extends GetxController {
  late final KidsProgramItem item = Get.arguments as KidsProgramItem;
  final RxInt selectedIndex = 0.obs;

  void selectImage(int index) => selectedIndex.value = index;
}