import 'package:diamond_club/feature/splash_screen/splash_screen.dart';
import 'package:get/get.dart';


final List<GetPage> routes =[
  GetPage( name: AppRoutes.SPLASHSCREEN, page: ()=>  const SplashScreen()),
];

class AppRoutes {
  AppRoutes._();
  static const String SPLASHSCREEN = "/";
  static const String WELCOMESCREEN = "/WelcomeScreen";
}