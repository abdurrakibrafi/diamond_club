class RoomImage {
  final String category; // Overview, Bedroom, Terrace, Bathroom, Kitchen
  final String image;

  RoomImage({required this.category, required this.image});
}

class RoomModel {
  final String name;
  final String beds;
  final String view;
  final String sqFt;
  final String sqM;
  final String about;
  final List<RoomImage> images; // category onujayi grouped thakte hobe
  final List<String> bedsAndBedding;
  final String? beddingNote;
  final List<String> roomFeatures;
  final List<String> bathFeatures;

  RoomModel({
    required this.name,
    required this.beds,
    required this.view,
    required this.sqFt,
    required this.sqM,
    required this.about,
    required this.images,
    required this.bedsAndBedding,
    this.beddingNote,
    required this.roomFeatures,
    required this.bathFeatures,
  });

  String get thumbnail => images.first.image;

  List<String> get categories =>
      images.map((e) => e.category).toSet().toList();

  List<RoomImage> imagesOf(String category) =>
      images.where((e) => e.category == category).toList();

  int firstIndexOf(String category) =>
      images.indexWhere((e) => e.category == category);
}