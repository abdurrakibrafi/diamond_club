import 'package:diamond_club/feature/inquiry/inquiry_binding.dart';
import 'package:diamond_club/feature/inquiry/inquiry_screen.dart';
import 'package:diamond_club/feature/navigation/navigation_binding.dart';
import 'package:diamond_club/feature/navigation/navigation_screen.dart';
import 'package:diamond_club/feature/splash_screen/splash_screen.dart';
import 'package:get/get.dart';


final List<GetPage> routes =[
  GetPage( name: AppRoutes.SPLASHSCREEN, page: ()=>  const SplashScreen()),
  GetPage(name: AppRoutes.NAVIGATIONBAR, page: () => const NavigationScreen(), binding: NavigationBinding(),),
  GetPage(name: AppRoutes.INQUIRYSCREEN, page: () => const InquiryScreen(), binding: InquiryBinding(),),
];

class AppRoutes {
  AppRoutes._();
  static const String SPLASHSCREEN = "/";
  static const String NAVIGATIONBAR = '/navigation';
  static const String INQUIRYSCREEN = '/inquiry';
}