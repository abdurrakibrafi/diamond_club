class ImageTile {
  final String label;
  final String image;

  ImageTile({required this.label, required this.image});
}

class ResortModel {
  final String name;
  final String heroImage;
  final List<ImageTile> sections;

  ResortModel({
    required this.name,
    required this.heroImage,
    required this.sections,
  });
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