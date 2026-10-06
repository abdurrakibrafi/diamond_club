import 'package:diamond_club/data/models/amenity_models.dart';
import 'package:diamond_club/data/models/dining_models.dart';
import 'package:diamond_club/data/models/room_models.dart';

class ImageTile {
  final String label;
  final String image;

  ImageTile({required this.label, required this.image});
}

class ResortModel {
  final String name;

  /// "Where you'll stay" card e dekhabe
  final String heroImage;

  /// Resort Details screen er hero te dekhabe. Na dile [heroImage] i use hoy.
  final String? detailHeroImage;

  final List<ImageTile> sections; // Rooms & Suits, Dining, Spa...

  /// Resort-specific data. Null hole oi screen default placeholder dekhabe.
  final List<RoomModel>? rooms;
  final List<RestaurantModel>? dining;
  final List<PoolModel>? pools;
  final List<WellnessSection>? wellness;
  final PoolModel? spa;

  ResortModel({
    required this.name,
    required this.heroImage,
    this.detailHeroImage,
    required this.sections,
    this.rooms,
    this.dining,
    this.pools,
    this.wellness,
    this.spa,
  });

  String get detailImage => detailHeroImage ?? heroImage;
}

class EventDetailModel {
  final String title;
  final String subtitle;
  final String heroImage;
  final List<String> partners;
  final List<String> highlights;
  final List<String> about;
  final List<ResortModel> stays;

  /// Experiences screen e section er nam (Gold e "Programs")
  final String experiencesTitle;
  final List<ImageTile> experiences;
  final List<ImageTile> explore;

  EventDetailModel({
    required this.title,
    required this.subtitle,
    required this.heroImage,
    required this.partners,
    required this.highlights,
    required this.about,
    required this.stays,
    this.experiencesTitle = 'Experiences',
    required this.experiences,
    required this.explore,
  });
}