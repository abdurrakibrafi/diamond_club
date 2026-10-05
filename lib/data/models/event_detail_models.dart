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

  /// Ei resort er Rooms & Suits data. Na dile default placeholder rooms dekhabe.
  final List<RoomModel>? rooms;

  ResortModel({
    required this.name,
    required this.heroImage,
    this.detailHeroImage,
    required this.sections,
    this.rooms,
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
    required this.experiences,
    required this.explore,
  });
}