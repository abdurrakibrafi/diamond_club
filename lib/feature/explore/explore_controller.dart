import 'package:diamond_club/feature/navigation/navigation_controller.dart';
import 'package:diamond_club/site/site_navigator.dart';
import 'package:get/get.dart';

class HomeService {
  const HomeService({
    required this.title,
    required this.subtitle,
    required this.image,
    this.showLogo = false,
    this.opensPassover = false,
    this.href,
  });

  final String title;
  final String subtitle;
  final String image;
  final bool showLogo;
  final bool opensPassover;

  /// Website page the card links to (same as the website home page).
  final String? href;
}

class ExploreController extends GetxController {
  /// Same four services as the website home page.
  final List<HomeService> services = const [
    HomeService(
      title: 'PASSOVER COLLECTION',
      subtitle: 'Three exceptional Passover experiences. One standard of excellence.',
      image: 'home_passover_collection.webp',
      showLogo: true,
      opensPassover: true,
    ),
    HomeService(
      title: 'Casa Nizuc',
      subtitle: 'Year-round luxury kosher hospitality in the heart of Riviera Maya.',
      image: 'home_casa_nizuc.webp',
      href: '/casa-nizuc',
    ),
    HomeService(
      title: 'Weddings & Destination Events',
      subtitle: 'Extraordinary celebrations designed and produced by our expert team.',
      image: 'home_weddings_destination_events.webp',
      href: '/weddings-events',
    ),
    HomeService(
      title: 'Private Events',
      subtitle: 'Let us create your dream destination event',
      image: 'home_private_events.webp',
      href: '/offerings/private-events',
    ),
  ];

  void onServiceTap(HomeService service) {
    if (service.opensPassover) {
      Get.find<NavigationController>().changeTab(1);
    } else {
      SiteNavigator.open(service.href, currentPath: SitePaths.home);
    }
  }
}
