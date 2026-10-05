import 'package:diamond_club/data/dining_data.dart';
import 'package:diamond_club/data/models/dining_models.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:get/get.dart';

/// Screen 1: Dining list (resort onujayi alada)
class DiningController extends GetxController {
  late final List<RestaurantModel> restaurants =
  Get.arguments is List<RestaurantModel>
      ? Get.arguments as List<RestaurantModel>
      : DiningData.restaurants;

  void onRestaurantTap(RestaurantModel restaurant) {
    Get.toNamed(AppRoutes.RESTAURANTDETAILS, arguments: restaurant);
  }
}

/// Screen 2: Restaurant Details
class RestaurantDetailsController extends GetxController {
  late final RestaurantModel restaurant = Get.arguments as RestaurantModel;
  final RxInt selectedIndex = 0.obs;

  void selectImage(int index) => selectedIndex.value = index;
}