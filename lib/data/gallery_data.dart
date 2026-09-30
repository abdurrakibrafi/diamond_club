import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/gallery_models.dart';

class GalleryData {
  GalleryData._();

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

  static List<String> _imgs(int shift, int count) =>
      List.generate(count, (i) => _pool[(i + shift) % _pool.length]);

  // TODO: API theke ashbe
  static List<GallerySection> get sections => [
    GallerySection(
      tab: 'Resort View',
      title: 'Overview',
      images: _imgs(0, 9),
    ),
    GallerySection(
      tab: 'Rooms & Suits',
      title: 'Rooms & Suits',
      images: _imgs(2, 3),
    ),
    GallerySection(
      tab: 'Pools & Beach',
      title: 'Pools & Beach',
      images: _imgs(4, 2),
    ),
    GallerySection(
      tab: 'Dining',
      title: 'Dining',
      images: _imgs(6, 3),
    ),
    GallerySection(
      tab: 'Wedding Events',
      title: 'Wedding Events',
      images: _imgs(1, 2),
    ),
  ];
}