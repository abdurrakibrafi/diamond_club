import 'package:diamond_club/data/dining_data.dart';
import 'package:diamond_club/data/models/dining_models.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:get/get.dart';

/// Screen 1: Dining list
class DiningController extends GetxController {
  final List<RestaurantModel> restaurants = DiningData.restaurants;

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