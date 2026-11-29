import 'package:diamond_club/feature/profile/contact/contact_controller.dart';
import 'package:diamond_club/feature/profile/rate_us/rate_us_controller.dart';
import 'package:diamond_club/feature/profile/share_app/share_app_controller.dart';
import 'package:get/get.dart';

class RateUsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RateUsController>(() => RateUsController());
  }
}

class ContactBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ContactController>(() => ContactController());
  }
}

class ShareAppBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ShareAppController>(() => ShareAppController());
  }
}
