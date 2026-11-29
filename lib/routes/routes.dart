import 'package:diamond_club/feature/navigation/navigation_binding.dart';
import 'package:diamond_club/feature/navigation/navigation_screen.dart';
import 'package:diamond_club/feature/splash_screen/splash_screen.dart';
import 'package:diamond_club/feature/auth/auth_bindings.dart';
import 'package:diamond_club/feature/auth/sign_in_screen.dart';
import 'package:diamond_club/feature/auth/sign_up_screen.dart';
import 'package:diamond_club/feature/profile/contact/contact_screen.dart';
import 'package:diamond_club/feature/profile/privacy/privacy_screen.dart';
import 'package:diamond_club/feature/profile/profile_bindings.dart';
import 'package:diamond_club/feature/profile/rate_us/rate_us_screen.dart';
import 'package:diamond_club/feature/profile/share_app/share_app_screen.dart';
import 'package:diamond_club/feature/profile/terms/terms_screen.dart';
import 'package:diamond_club/feature/profile/about/about_screen.dart';
import 'package:get/get.dart';


final List<GetPage> routes =[
  GetPage( name: AppRoutes.SPLASHSCREEN, page: ()=>  const SplashScreen()),
  GetPage(name: AppRoutes.NAVIGATIONBAR, page: () => const NavigationScreen(), binding: NavigationBinding(),),
  GetPage(name: AppRoutes.TERMS, page: () => const TermsScreen(),),
  GetPage(name: AppRoutes.SHAREAPP, page: () => const ShareAppScreen(), binding: ShareAppBinding(),),
  GetPage(name: AppRoutes.RATEUS, page: () => const RateUsScreen(), binding: RateUsBinding(),),
  GetPage(name: AppRoutes.PRIVACY, page: () => const PrivacyScreen(),),
  GetPage(name: AppRoutes.CONTACT, page: () => const ContactScreen(), binding: ContactBinding(),),
  GetPage(name: AppRoutes.SIGNIN, page: () => const SignInScreen(), binding: SignInBinding(),),
  GetPage(name: AppRoutes.SIGNUP, page: () => const SignUpScreen(), binding: SignUpBinding(),),
  GetPage(name: AppRoutes.ABOUT, page: () => const AboutScreen()),
];

class AppRoutes {
  AppRoutes._();
  static const String SPLASHSCREEN = "/";
  static const String NAVIGATIONBAR = '/navigation';
  static const String TERMS = '/terms';
  static const String SHAREAPP = '/share-app';
  static const String RATEUS = '/rate-us';
  static const String PRIVACY = '/privacy';
  static const String CONTACT = '/contact';
  static const String SIGNIN = '/sign-in';
  static const String SIGNUP = '/sign-up';
  static const String ABOUT = '/about';
}