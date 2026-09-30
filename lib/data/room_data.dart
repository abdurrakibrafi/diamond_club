import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/room_models.dart';

class RoomData {
  RoomData._();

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

  static List<RoomImage> _images(int shift) {
    String p(int i) => _pool[(i + shift) % _pool.length];

    return [
      for (int i = 0; i < 9; i++) RoomImage(category: 'Overview', image: p(i)),
      for (int i = 0; i < 3; i++)
        RoomImage(category: 'Bedroom', image: p(i + 2)),
      RoomImage(category: 'Terrace', image: p(4)),
      for (int i = 0; i < 2; i++)
        RoomImage(category: 'Bathroom', image: p(i + 5)),
      RoomImage(category: 'Kitchen', image: p(7)),
    ];
  }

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

  static List<RoomModel> get rooms => [
    RoomModel(
      name: 'Deluxe Room',
      beds: '1 King or 2 Queen Beds',
      view: 'Ocean View',
      sqFt: '592 Sq Ft.',
      sqM: '55 Sq M.',
      about: _about,
      images: _images(0),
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
      images: _images(3),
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
      images: _images(6),
      bedsAndBedding: const ['1 King Bed', 'Duvet and Frette luxury linens'],
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    ),
  ];
}