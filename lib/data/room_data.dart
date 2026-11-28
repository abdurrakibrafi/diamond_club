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