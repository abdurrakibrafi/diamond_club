import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/amenity_models.dart';
import 'package:diamond_club/data/models/dining_models.dart';

class AmenityData {
  AmenityData._();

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

  static List<String> _images(int shift, {int count = 4}) =>
      List.generate(count, (i) => _pool[(i + shift) % _pool.length]);

  static const String _poolAbout =
      'Each pool is designed to create a luxurious and serene atmosphere. Relax in the hammocks and bask in the warm sun while savoring delicious food or a specialty cocktail.';

  static const List<ScheduleRow> _poolSchedule = [
    ScheduleRow(days: 'Mon, Wed, Fri-Sun', hours: '5:30 PM-11:00 PM'),
  ];

  // TODO: API theke ashbe
  static List<PoolModel> get pools => [
    PoolModel(
      name: 'Cabanas',
      location: 'Beach',
      locationDetail: 'Beach',
      about: _poolAbout,
      images: _images(0),
      schedule: _poolSchedule,
    ),
    PoolModel(
      name: 'Family Pool',
      location: 'Outdoor, On Property',
      locationDetail: 'Beach',
      about: _poolAbout,
      images: _images(1),
      schedule: _poolSchedule,
    ),
    PoolModel(
      name: 'Serenity Pool',
      location: 'Outdoor, On Property',
      locationDetail: 'Outdoor, On Property',
      about: _poolAbout,
      images: _images(2),
      schedule: _poolSchedule,
    ),
    PoolModel(
      name: 'Main Pool',
      location: 'Outdoor, On Property',
      locationDetail: 'Outdoor, On Property',
      about: _poolAbout,
      images: _images(3),
      schedule: _poolSchedule,
    ),
    PoolModel(
      name: 'Whirlpool',
      location: 'At the Family Pool Area',
      locationDetail: 'At the Family Pool Area',
      about: _poolAbout,
      images: _images(4),
      schedule: _poolSchedule,
    ),
  ];

  static const String _classDesc =
      'Yoga classes, meditation, wellness workshops, and fitness classes.';

  // TODO: API theke ashbe
  static List<WellnessSection> get wellnessSections => [
    WellnessSection(
      title: 'Wellness Deck',
      items: [
        WellnessItem(
          title: 'Salt & Soul Yoga',
          description: _classDesc,
          image: _pool[0],
        ),
        WellnessItem(
          title: 'Soak Rituals',
          description:
          'Indulge in a private wellness experience with our Soak Ritual.',
          image: _pool[1],
        ),
        WellnessItem(
          title: 'Meditation',
          description: _classDesc,
          image: _pool[2],
        ),
        WellnessItem(
          title: 'Salt & Soul Yoga',
          description: _classDesc,
          image: _pool[3],
        ),
        WellnessItem(
          title: 'Rola Spin Classes',
          description: _classDesc,
          image: _pool[4],
        ),
        WellnessItem(
          title: 'Hit - Pilates - Zumba',
          description: _classDesc,
          image: _pool[5],
        ),
        WellnessItem(
          title: 'Latin Dance Classes',
          description: _classDesc,
          image: _pool[6],
        ),
        WellnessItem(
          title: 'Aqua Zumba',
          description: _classDesc,
          image: _pool[7],
        ),
      ],
    ),
    WellnessSection(
      title: 'Fitness Center',
      items: [
        WellnessItem(
          title: 'Athletic Club',
          description:
          'Stay active with our daily fitness classes, ranging from exercise classes to guided workouts.',
          image: _pool[8],
        ),
      ],
    ),
  ];
}