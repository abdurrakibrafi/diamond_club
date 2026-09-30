import 'package:diamond_club/data/models/amenity_models.dart';
import 'package:diamond_club/data/spa_data.dart';
import 'package:get/get.dart';

class SpaController extends GetxController {
  final PoolModel spa = SpaData.spa;
  final RxInt selectedIndex = 0.obs;

  void selectImage(int index) => selectedIndex.value = index;
}