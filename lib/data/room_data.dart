import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/room_models.dart';

class RoomData {
  RoomData._();

  // ---------------- Shared placeholder text ----------------
  static const String _about =
      '1 King or 2 Queen Beds – Rollaway Bed Available upon request, Private, Furnished Terrace';

  static const List<String> _bedding = [
    '1 King or 2 Queen Beds',
    'Cribs permitted',
    'Duvet and Frette luxury linens',
  ];

  static const List<String> _roomFeatures = [
    'Air-conditioned',
    'Connecting rooms are available (for some rooms)',
    'Terrace',
  ];

  static const List<String> _bathFeatures = [
    'Marble bathroom',
    'Separate bathtub and shower',
    'Double vanities',
    'Whirlpool fits 1',
    'Lighted makeup mirror',
  ];

  // ---------------- Helpers ----------------
  /// Category onujayi grouped image list (RoomModel e grouped thakte hobe)
  static List<RoomImage> _gallery({
    required List<String> overview,
    required List<String> bedroom,
    required List<String> terrace,
    required List<String> bathroom,
    required List<String> kitchen,
  }) {
    return [
      for (final i in overview) RoomImage(category: 'Overview', image: i),
      for (final i in bedroom) RoomImage(category: 'Bedroom', image: i),
      for (final i in terrace) RoomImage(category: 'Terrace', image: i),
      for (final i in bathroom) RoomImage(category: 'Bathroom', image: i),
      for (final i in kitchen) RoomImage(category: 'Kitchen', image: i),
    ];
  }

  /// List ta [n] ghor ghurie dey, jate prottek room er prothom image alada hoy
  static List<String> _rotate(List<String> list, int n) {
    final k = n % list.length;
    return [...list.skip(k), ...list.take(k)];
  }

  // ======================================================================
  // THE ST. REGIS KANAI RESORT
  // ======================================================================
  static const List<String> _kanaiOverview = [
    ImagesLink.overview,
    ImagesLink.bedroom_1,
    ImagesLink.bedroom_2,
    ImagesLink.bedroom_3,
    ImagesLink.bedroom_4,
  ];

  static const List<String> _kanaiBedroom = [
    ImagesLink.bedroom_5,
    ImagesLink.bedroom_6,
    ImagesLink.bedroom_7,
  ];

  static const List<String> _kanaiBathroom = [
    ImagesLink.bathroom_one,
    ImagesLink.bathroom_two,
  ];

  static List<RoomImage> _kanaiImages(int shift) => _gallery(
    overview: _rotate(_kanaiOverview, shift),
    bedroom: _kanaiBedroom,
    terrace: const [ImagesLink.tarrace],
    bathroom: _kanaiBathroom,
    kitchen: const [ImagesLink.kitchen],
  );

  // TODO: API theke ashbe (size/feature text placeholder)
  static List<RoomModel> get kanaiRooms => [
    RoomModel(
      name: 'Deluxe Room',
      beds: '1 King or 2 Queen Beds',
      view: 'Ocean View',
      sqFt: '592 Sq Ft.',
      sqM: '55 Sq M.',
      about: _about,
      images: _kanaiImages(0),
      bedsAndBedding: _bedding,
      beddingNote: '*Rollaway Bed Available upon Request',
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    ),
    RoomModel(
      name: 'Grand Luxe Plunge Pool Room',
      beds: '1 King or 2 Queen Beds',
      view: 'Ocean View',
      sqFt: '650 Sq Ft.',
      sqM: '60 Sq M.',
      about: _about,
      images: _kanaiImages(1),
      bedsAndBedding: _bedding,
      beddingNote: '*Rollaway Bed Available upon Request',
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    ),
    RoomModel(
      name: 'Riviera Luxe Room',
      beds: '1 King',
      view: 'Ocean View',
      sqFt: '540 Sq Ft.',
      sqM: '50 Sq M.',
      about: '1 King Bed – Private, Furnished Terrace',
      images: _kanaiImages(2),
      bedsAndBedding: const ['1 King Bed', 'Duvet and Frette luxury linens'],
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    ),
  ];

  // ======================================================================
  // THE EDITION RESORT
  // ======================================================================
  static List<RoomImage> _editionImages(List<String> overview) => _gallery(
    overview: overview,
    bedroom: const [
      ImagesLink.edi_bedroom_1,
      ImagesLink.edi_bedroom_2,
      ImagesLink.edi_bedroom_3,
    ],
    terrace: const [ImagesLink.tarrace_1],
    bathroom: const [ImagesLink.bathroom_1, ImagesLink.bathroom_2],
    kitchen: const [ImagesLink.kitchen_1],
  );

  // TODO: API theke ashbe (size/feature text placeholder)
  static List<RoomModel> get editionRooms => [
    RoomModel(
      name: 'Deluxe Room',
      beds: '1 King or 2 Queen Beds',
      view: 'Mangrove View',
      sqFt: '592 Sq Ft.',
      sqM: '55 Sq M.',
      about: _about,
      images: _editionImages(const [
        ImagesLink.deluxe_room,
        ImagesLink.overview_1,
        ImagesLink.overview_2,
        ImagesLink.premier_room,
      ]),
      bedsAndBedding: _bedding,
      beddingNote: '*Rollaway Bed Available upon Request',
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    ),
    RoomModel(
      name: 'Premier Plunge Pool Room',
      beds: '1 King or 2 Queen Beds',
      view: 'Ocean View',
      sqFt: '650 Sq Ft.',
      sqM: '60 Sq M.',
      about: _about,
      images: _editionImages(const [
        ImagesLink.premier_room,
        ImagesLink.overview_1,
        ImagesLink.overview_2,
        ImagesLink.deluxe_room,
      ]),
      bedsAndBedding: _bedding,
      beddingNote: '*Rollaway Bed Available upon Request',
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    ),
    RoomModel(
      name: 'Premier Plunge Pool Suite',
      beds: '1 King Bedroom',
      view: 'Ocean or Mangrove View',
      sqFt: '720 Sq Ft.',
      sqM: '67 Sq M.',
      about: '1 King Bedroom – Private Plunge Pool, Furnished Terrace',
      images: _editionImages(const [
        ImagesLink.overview_1,
        ImagesLink.overview_2,
        ImagesLink.deluxe_room,
        ImagesLink.premier_room,
      ]),
      bedsAndBedding: const ['1 King Bed', 'Duvet and Frette luxury linens'],
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    ),
    RoomModel(
      name: '1 Bedroom Plunge Pool Room Suite',
      beds: '1 King Bedroom',
      view: 'Ocean or Mangrove View',
      sqFt: '780 Sq Ft.',
      sqM: '72 Sq M.',
      about: '1 King Bedroom – Private Plunge Pool, Furnished Terrace',
      images: _editionImages(const [
        ImagesLink.overview_2,
        ImagesLink.overview_1,
        ImagesLink.premier_room,
        ImagesLink.deluxe_room,
      ]),
      bedsAndBedding: const ['1 King Bed', 'Duvet and Frette luxury linens'],
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    ),
  ];

  // ======================================================================
  // CASA NIZUC
  // ======================================================================
  static const List<String> _nizucRoomPhotos = [
    ImagesLink.nizuc_deluxe_room,
    ImagesLink.nizuc_junior_room,
    ImagesLink.nizuc_room,
    ImagesLink.nizuc_master_room,
  ];

  static const String _nizucAbout =
      '1 King or 2 Queen Beds – Rollaway Bed Available upon request, Private Balcony with Soaking Tub, Sea Bed';

  /// [index] = room er position. Nijer room image prothome (list er thumbnail),
  /// tarpor baki room, tarpor bedroom. Casa Nizuc e Kitchen category nei.
  static List<RoomImage> _nizucImages(int index) {
    final own = _nizucRoomPhotos[index];

    return _gallery(
      overview: [
        own,
        ..._nizucRoomPhotos.where((p) => p != own),
        ImagesLink.nizuc_bedroom_1,
        ImagesLink.nizuc_bedroom_2,
      ],
      bedroom: const [
        ImagesLink.nizuc_bedroom_1,
        ImagesLink.nizuc_bedroom_2,
      ],
      terrace: const [ImagesLink.nizuc_tarrace],
      bathroom: const [
        ImagesLink.nizuc_bathroom_1,
        ImagesLink.nizuc_bathroom_2,
      ],
      kitchen: const [],
    );
  }

  // TODO: API theke ashbe. Master Room er size Figma theke, baki room er size placeholder.
  static List<RoomModel> get nizucRooms => [
    RoomModel(
      name: 'Deluxe Room',
      beds: '1 King or 2 Queen Beds',
      view: 'Ocean View',
      sqFt: '540 Sq Ft.',
      sqM: '50.2 Sq M.',
      about: _nizucAbout,
      images: _nizucImages(0),
      bedsAndBedding: _bedding,
      beddingNote: '*Rollaway Bed Available upon Request',
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    ),
    RoomModel(
      name: 'Junior Room',
      beds: '1 King or 2 Queen Beds',
      view: 'Ocean View',
      sqFt: '600 Sq Ft.',
      sqM: '55.7 Sq M.',
      about: _nizucAbout,
      images: _nizucImages(1),
      bedsAndBedding: _bedding,
      beddingNote: '*Rollaway Bed Available upon Request',
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    ),
    RoomModel(
      name: 'Nizuc',
      beds: '2 Bedroom',
      view: 'Ocean View',
      sqFt: '1,100 Sq Ft.',
      sqM: '102 Sq M.',
      about: '2 Bedroom Suite – Private Balcony with Soaking Tub, Sea Bed',
      images: _nizucImages(2),
      bedsAndBedding: const [
        '2 Bedroom Suite',
        'Duvet and Frette luxury linens',
      ],
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    ),
    RoomModel(
      name: 'Master Room',
      beds: '1 King Bedroom',
      view: 'Ocean View',
      sqFt: '675 Sq Ft.',
      sqM: '62.7 Sq M.',
      about: _nizucAbout,
      images: _nizucImages(3),
      bedsAndBedding: _bedding,
      beddingNote: '*Rollaway Bed Available upon Request',
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    ),
  ];

  // ======================================================================
  // DEFAULT (Park Hyatt, Waldorf: jotokkhon real image na ashe, placeholder)
  // ======================================================================
  static const List<String> _pool = [
    ImagesLink.exploreHero,
    ImagesLink.eventsHero,
    ImagesLink.servicePassover,
    ImagesLink.serviceCasaNizuc,
    ImagesLink.serviceWeddings,
    ImagesLink.servicePrivate,
    ImagesLink.programReserve,
    ImagesLink.programGuettaway,
    ImagesLink.programDiamondBlue,
  ];

  static List<RoomImage> _placeholderImages(int shift) {
    String p(int i) => _pool[(i + shift) % _pool.length];

    return _gallery(
      overview: [for (int i = 0; i < 5; i++) p(i)],
      bedroom: [p(5), p(6), p(7)],
      terrace: [p(8)],
      bathroom: [p(0), p(1)],
      kitchen: [p(2)],
    );
  }

  static List<RoomModel> get defaultRooms => [
    RoomModel(
      name: 'Deluxe Room',
      beds: '1 King or 2 Queen Beds',
      view: 'Ocean View',
      sqFt: '592 Sq Ft.',
      sqM: '55 Sq M.',
      about: _about,
      images: _placeholderImages(0),
      bedsAndBedding: _bedding,
      beddingNote: '*Rollaway Bed Available upon Request',
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    ),
    RoomModel(
      name: 'Grand Luxe Room',
      beds: '1 King or 2 Queen Beds',
      view: 'Ocean View',
      sqFt: '650 Sq Ft.',
      sqM: '60 Sq M.',
      about: _about,
      images: _placeholderImages(3),
      bedsAndBedding: _bedding,
      beddingNote: '*Rollaway Bed Available upon Request',
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    ),
  ];
}