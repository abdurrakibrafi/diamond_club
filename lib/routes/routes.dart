import 'package:diamond_club/feature/navigation/navigation_binding.dart';
import 'package:diamond_club/feature/navigation/navigation_screen.dart';
import 'package:diamond_club/feature/splash_screen/splash_screen.dart';
import 'package:get/get.dart';


final List<GetPage> routes =[
  GetPage( name: AppRoutes.SPLASHSCREEN, page: ()=>  const SplashScreen()),
  GetPage(name: AppRoutes.NAVIGATIONBAR, page: () => const NavigationScreen(), binding: NavigationBinding(),),
];

class AppRoutes {
  AppRoutes._();
  static const String SPLASHSCREEN = "/";
  static const String NAVIGATIONBAR = '/navigation';
}