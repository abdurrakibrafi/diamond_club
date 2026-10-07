import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/amenity_models.dart';
import 'package:diamond_club/data/models/dining_models.dart';

/// Resort-wise Dining, Pools, Wellness data.
/// TODO: API ready hole ei pura file API response diye replace hobe.
class ResortAmenities {
  ResortAmenities._();

  // ======================================================================
  // DINING
  // ======================================================================
  static const List<ScheduleRow> _diningSchedule = [
    ScheduleRow(days: 'Mon, Wed, Fri-Sun', hours: '5:30 PM-11:00 PM'),
    ScheduleRow(days: 'Tue, Thu', hours: 'Closed', closed: true),
  ];

  static const List<ScheduleRow> _nizucDiningSchedule = [
    ScheduleRow(days: 'Everyday', hours: '01:00 PM-11:00 PM'),
  ];

  static RestaurantModel _restaurant(
      String name,
      String cuisine,
      List<String> images, {
        String about = 'Description coming soon.',
        List<ScheduleRow>? schedule,
        String dressCode = 'Casual',
      }) {
    return RestaurantModel(
      name: name,
      cuisine: cuisine,
      about: about,
      images: images,
      schedule: schedule ?? _diningSchedule,
      dressCode: dressCode,
    );
  }

  // The St. Regis Kanai Resort
  static List<RestaurantModel> get kanaiDining => [
    _restaurant("KI'IS Fine Fusion", 'Other', [ImagesLink.fine_fusion]),
    _restaurant("SO'OL - Steak House", 'Seafood', [ImagesLink.steak_house]),
    _restaurant('Pool Bar', 'Mediterranean', [ImagesLink.pool_bar]),
    _restaurant('Lobby Bar', 'Multiple cuisines', [ImagesLink.lobby_bar]),
    _restaurant(
      'Toro',
      'Latin American',
      [ImagesLink.toro],
      about:
      'Dine amidst an eclectic, well-appointed residential environment at Toro restaurant. This bespoke dining venue invites guests to sample dishes reflecting the spirit of Mexico and Latin America under the direction of Chef Richard Sandoval.',
    ),
  ];

  // The Edition Resort
  static List<RestaurantModel> get editionDining => [
    _restaurant("KI'IS Fine Fusion", 'Other', [ImagesLink.fine_fusion]),
    _restaurant("SO'OL - Steak House", 'Seafood', [ImagesLink.steak_house]),
    _restaurant('Pool Bar', 'Mediterranean', [ImagesLink.pool_bar]),
    _restaurant(
      'Kitchen Restaurant',
      'Multiple cuisines',
      [ImagesLink.lobby_bar],
    ),
    _restaurant(
      'Mexican Cantina',
      'Multiple cuisines',
      [ImagesLink.mexican_cantina],
    ),
    _restaurant(
      'Soul Smoke & Grill',
      'Multiple cuisines',
      [ImagesLink.smokers],
    ),
    _restaurant('Pizza', 'Multiple cuisines', [ImagesLink.pizza]),
    // TODO: Coco Cafe ar Cremo Ice Cream er photo ekhono pai ni (placeholder)
    _restaurant('Coco Cafe', 'Multiple cuisines', [ImagesLink.pool_bar]),
    _restaurant(
      'Cremo Ice Cream',
      'Multiple cuisines',
      [ImagesLink.pool_bar],
    ),
  ];

  // Casa Nizuc
  // Aashan er about/schedule/dress code Figma theke, baki restaurant er placeholder
  static List<RestaurantModel> get nizucDining => [
    _restaurant(
      'Mayim',
      'International',
      [ImagesLink.nizuc_mayim],
      schedule: _nizucDiningSchedule,
    ),
    _restaurant(
      'Åshân',
      'Steakhouse',
      [ImagesLink.nizuc_ashan],
      about:
      'The Temple of Taste. Experience premium steaks with perfect texture and smoky flavors in a natural Eden. Nature and cuisine intertwine here for an unforgettable sensory journey. Enjoy to the last bite!',
      schedule: _nizucDiningSchedule,
      dressCode: 'Formal',
    ),
    _restaurant(
      'Zait',
      'Mediterranean',
      [ImagesLink.nizuc_zait],
      schedule: _nizucDiningSchedule,
    ),
    _restaurant(
      'Noam',
      'Coffee House',
      [ImagesLink.nizuc_noam],
      schedule: _nizucDiningSchedule,
    ),
    // TODO: Ofek Rooftop er alada photo pele ekhane dite hobe (ekhon Noam er image)
    _restaurant(
      'Ofek Rooftop',
      'Coffee House',
      [ImagesLink.nizuc_noam],
      schedule: _nizucDiningSchedule,
    ),
  ];

  // ======================================================================
  // POOLS
  // ======================================================================
  static const String _poolAbout =
      'Each pool is designed to create a luxurious and serene atmosphere. Relax in the hammocks and bask in the warm sun while savoring delicious food or a specialty cocktail.';

  static const List<ScheduleRow> _poolSchedule = [
    ScheduleRow(days: 'Mon, Wed, Fri-Sun', hours: '5:30 PM-11:00 PM'),
  ];

  static PoolModel _pool(
      String name,
      String location,
      List<String> images, {
        String? locationDetail,
      }) {
    return PoolModel(
      name: name,
      location: location,
      locationDetail: locationDetail ?? location,
      about: _poolAbout,
      images: images,
      schedule: _poolSchedule,
    );
  }

  // The St. Regis Kanai Resort
  static List<PoolModel> get kanaiPools => [
    _pool('Cabanas', 'Beach', [ImagesLink.cabanas]),
    _pool(
      'Family Pool',
      'Outdoor, On Property',
      [
        ImagesLink.family_pool,
        ImagesLink.family_pool_2,
        ImagesLink.st_main_pool,
        ImagesLink.whirlpool,
      ],
      locationDetail: 'Beach',
    ),
    // TODO: Serenity Pool er alada photo ekhono pai ni (placeholder)
    _pool(
      'Serenity Pool',
      'Outdoor, On Property',
      [ImagesLink.family_pool_2],
    ),
    _pool('Main Pool', 'Outdoor, On Property', [ImagesLink.st_main_pool]),
    _pool(
      'Whirlpool',
      'At the Family Pool Area',
      [ImagesLink.whirlpool],
    ),
  ];

  // The Edition Resort
  static List<PoolModel> get editionPools => [
    _pool('Main Pool', 'Outdoor', [ImagesLink.edi_main_pool]),
    _pool(
      "SO'OL Beach Club Pool",
      'Beach',
      [ImagesLink.beach_club_pool],
    ),
    _pool('Lagoon Pool', 'Outdoor', [ImagesLink.lagoon_pool]),
  ];

  // Casa Nizuc: prottek pool er details e nijer image prothome, tarpor baki 3 ta
  static List<PoolModel> get nizucPools {
    const infinity = ImagesLink.nizuc_infinity_pool;
    const beaches = ImagesLink.nizuc_beaches;
    const poolBar = ImagesLink.nizuc_pool_bar;
    const cabanas = ImagesLink.nizuc_private_caanas;

    return [
      _pool(
        'Ocean Front Infinity Pool',
        'Beach',
        [infinity, beaches, poolBar, cabanas],
      ),
      _pool(
        'Diamond Exclusive Beaches',
        'Beach',
        [beaches, infinity, poolBar, cabanas],
      ),
      _pool('Pool Bar', 'Pool', [poolBar, infinity, beaches, cabanas]),
      _pool(
        'Private Cabanas',
        'Beach',
        [cabanas, infinity, beaches, poolBar],
      ),
    ];
  }

  // ======================================================================
  // WELLNESS & FITNESS
  // ======================================================================
  static const String _classDesc =
      'Yoga classes, meditation, wellness workshops, and fitness classes.';

  static const String _spaAbout =
      'The spa offers hydrotherapy pools, a Turkish hammam, steam and chromotherapy treatment, massages, facials, a wellness deck, beauty salon, and a fitness center.';

  static WellnessItem _item(
      String title,
      String description,
      String image, {
        String location = 'Indoor',
        String? about,
        String hours = '09:00 AM-07:00 PM',
      }) {
    return WellnessItem(
      title: title,
      description: description,
      image: image,
      detail: PoolModel(
        name: title,
        location: location,
        locationDetail: location,
        about: about ?? description,
        images: [image],
        schedule: [
          ScheduleRow(days: 'Mon-Sun', hours: hours),
        ],
      ),
    );
  }

  static WellnessItem get _athleticClub => _item(
    'Athletic Club',
    'Stay active with our daily fitness classes, ranging from exercise classes to guided workouts.',
    ImagesLink.athletic_club,
  );

  // The St. Regis Kanai Resort (Spa alada tile, tai "The Spa" section nei)
  static List<WellnessSection> get kanaiWellness => [
    WellnessSection(
      title: 'Wellness Deck',
      items: [
        _item('Salt & Soul Yoga', _classDesc, ImagesLink.soul_yoga,
            location: 'Beach'),
        _item(
          'Soak Rituals',
          'Indulge in a private wellness experience with our Soak Ritual.',
          ImagesLink.soak_rituals,
        ),
        _item('Meditation', _classDesc, ImagesLink.meditation,
            location: 'Beach'),
        _item('Rola Spin Classes', _classDesc, ImagesLink.soul_yoga,
            location: 'Beach'),
        _item('Hit - Pilates - Zumba', _classDesc, ImagesLink.soul_yoga,
            location: 'Beach'),
        _item('Latin Dance Classes', _classDesc, ImagesLink.soul_yoga,
            location: 'Beach'),
        _item('Aqua Zumba', _classDesc, ImagesLink.soul_yoga,
            location: 'Pool'),
      ],
    ),
    WellnessSection(title: 'Fitness Center', items: [_athleticClub]),
  ];

  // The Edition Resort
  static List<WellnessSection> get editionWellness => [
    WellnessSection(
      title: 'The Spa',
      items: [
        _item('Spa', _spaAbout, ImagesLink.spa_wellness),
        _item(
          'Beauty Salon',
          'Detoxify, relax, and rejuvenate as the soothing steam restores your skin and spirit.',
          ImagesLink.beauty_salon,
        ),
        _item(
          'Body Treatments',
          'Our body rituals offer a journey of renewal through time-honored techniques and natural ingredients.',
          ImagesLink.body_treatments,
          about: _spaAbout,
        ),
      ],
    ),
    WellnessSection(
      title: 'Wellness Deck',
      items: [
        _item('Salt & Soul Yoga', _classDesc, ImagesLink.soul_yoga,
            location: 'Beach'),
        _item('Rola Spin Classes', _classDesc, ImagesLink.soul_yoga,
            location: 'Beach'),
        _item('Hit - Pilates - Zumba', _classDesc, ImagesLink.soul_yoga,
            location: 'Beach'),
        _item('Latin Dance Classes', _classDesc, ImagesLink.soul_yoga,
            location: 'Beach'),
        _item('Aqua Zumba', _classDesc, ImagesLink.soul_yoga,
            location: 'Pool'),
        _item(
          'Rituals',
          'Drawn from ancient traditions, our spa rituals are designed to restore balance and calm.',
          ImagesLink.rituals,
        ),
        _item('Meditation', _classDesc, ImagesLink.meditation,
            location: 'Beach'),
      ],
    ),
    WellnessSection(title: 'Fitness Center', items: [_athleticClub]),
  ];

  // Casa Nizuc. Massages er text/schedule/location Figma theke,
  // baki description gulo Figma te kata chilo tai nijer moto complete kora (placeholder).
  static List<WellnessSection> get nizucWellness => [
    WellnessSection(
      title: 'The Spa',
      items: [
        _item(
          'Facials',
          'Using carefully curated, prestige skincare and technology, our experts tailor each facial to your skin.',
          ImagesLink.nizuc_facials,
        ),
        _item(
          'Massages',
          'Deeply relaxing from head to toe, our range of massages are inspired by local traditions.',
          ImagesLink.nizuc_massages,
          location: 'Beach',
          hours: '8:00 AM-11:00 PM',
        ),
        _item(
          'Steam Room',
          'Detoxify, relax, and rejuvenate as the soothing steam restores your skin and spirit.',
          ImagesLink.nizuc_steam_room,
        ),
        _item(
          'Body treatments',
          'Our body rituals offer a journey of renewal through time-honored techniques and natural ingredients.',
          ImagesLink.nizuc_body_treatments,
        ),
      ],
    ),
    WellnessSection(
      title: 'Wellness Deck',
      items: [
        _item('Salt & Soul Yoga', _classDesc, ImagesLink.nizuc_soul_yoga,
            location: 'Beach'),
        _item(
          'Rituals',
          'Drawn from ancient traditions, our spa rituals are designed to restore balance and calm.',
          ImagesLink.nizuc_rituals,
        ),
        // TODO: Meditation er Casa Nizuc-specific photo pele ekhane dite hobe
        _item('Meditation', _classDesc, ImagesLink.meditation,
            location: 'Beach'),
      ],
    ),
    WellnessSection(
      title: 'Fitness Center',
      items: [
        _item(
          'Fitness with Haya',
          'Stay active with our daily fitness classes. Challenge your body with guided workouts.',
          ImagesLink.nizuc_with_haya,
        ),
        _item(
          'Floating Core Workout',
          'Engage in a unique pool-based workout with stunning views, built to challenge your core.',
          ImagesLink.nizuc_core_workout,
          location: 'Pool',
        ),
      ],
    ),
  ];
}