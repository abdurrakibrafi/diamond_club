import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/content_models.dart';
import 'package:diamond_club/data/models/event_detail_models.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class EventDetailsController extends GetxController {
  late final EventDetailModel event;

  // TODO: API ready hole ei placeholder image gulo replace hobe
  static const List<String> _pool = [
    ImagesLink.programReserve,
    ImagesLink.servicePassover,
    ImagesLink.serviceCasaNizuc,
    ImagesLink.serviceWeddings,
    ImagesLink.servicePrivate,
    ImagesLink.programGuettaway,
    ImagesLink.programDiamondBlue,
    ImagesLink.exploreHero,
    ImagesLink.eventsHero,
  ];

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    event = _buildEvent(args is ProgramModel ? args : null);
  }

  void onSeeDetails() => Get.toNamed(AppRoutes.EVENTEXPERIENCES);

  void onResortTap(ResortModel resort) {
    Get.toNamed(AppRoutes.RESORTDETAILS, arguments: resort);
  }

  void onTileTap(ImageTile tile) {
    switch (tile.label) {
      case 'Entertainment':
        Get.toNamed(AppRoutes.ENTERTAINMENT);
        break;
      case 'Kids Program':
        Get.toNamed(AppRoutes.KIDSPROGRAM);
        break;
      case 'Scholars':
        Get.toNamed(AppRoutes.SCHOLARS);
        break;
      case 'Attractions':
        Get.toNamed(AppRoutes.ATTRACTIONS);
        break;
      default:
      // TODO: Our Chefs, Kosher Supervision
        debugPrint('Tapped: ${tile.label}');
    }
  }

  List<ImageTile> _resortSections(List<String> images) {
    const labels = [
      'Rooms & Suits',
      'Dining',
      'Pools & Beach',
      'Wellness & Fitness',
      'Spa',
      'Gallery',
    ];
    return List.generate(
      labels.length,
          (i) => ImageTile(label: labels[i], image: images[i % images.length]),
    );
  }

  EventDetailModel _buildEvent(ProgramModel? program) {
    return EventDetailModel(
      title: program?.title ?? 'Diamond Club Reserve',
      subtitle: program?.subtitle ?? 'Our most exclusive Passover experience',
      heroImage: program?.image ?? _pool[0],
      partners: const ['ST.REGIS', 'PASSOVER 2027', 'EDITION'],
      highlights: const [
        'The highest level of luxury accommodations',
        'Exclusive service & personalized attention',
        'Premium dining & signature experience',
        'Limited availability',
      ],
      about: const [
        'This Passover, Diamond Club will host its renowned program in Kanai at the Edition Resort & The St. Regis Luxe Tower C, exclusively reserved for our guests, creating a luxurious and intimate Five-Diamond experience.',
        'Kanai provides an extraordinary luxury escape within a 680-acre gated sanctuary. This exclusive oasis is home to the prestigious St. Regis and Edition resorts, seamlessly blending opulence with the natural beauty of the Riviera Maya and a protected mangrove reserve. 91% of Kanai\'s landscape remains untouched, preserving local wildlife and the lush jungle environment.',
        'With 2 miles of pristine white sand, Kanai\'s beaches sit just half a mile from one of the world\'s largest coral reefs—a vibrant underwater haven of diverse marine life and stunning coral formations, making it a true paradise of nature.',
      ],
      stays: [
        ResortModel(
          name: 'The St. Regis Kanai Resort',
          heroImage: _pool[1],
          sections: _resortSections(_pool),
        ),
        ResortModel(
          name: 'The Edition Resort',
          heroImage: _pool[2],
          sections: _resortSections(_pool.reversed.toList()),
        ),
      ],
      experiences: [
        ImageTile(label: 'Entertainment', image: _pool[3]),
        ImageTile(label: 'Kids Program', image: _pool[4]),
        ImageTile(label: 'Scholars', image: _pool[5]),
        ImageTile(label: 'Our Chefs', image: _pool[6]),
        ImageTile(label: 'Kosher Supervision', image: _pool[7]),
      ],
      explore: [
        ImageTile(label: 'Attractions', image: _pool[8]),
      ],
    );
  }
}