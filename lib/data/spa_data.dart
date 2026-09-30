import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/amenity_models.dart';
import 'package:diamond_club/data/models/dining_models.dart';

class SpaData {
  SpaData._();

  static const List<String> _pool = [
    ImagesLink.servicePassover,
    ImagesLink.serviceCasaNizuc,
    ImagesLink.serviceWeddings,
    ImagesLink.servicePrivate,
    ImagesLink.programReserve,
    ImagesLink.programGuettaway,
  ];

  // TODO: API theke ashbe
  static PoolModel get spa => PoolModel(
    name: 'Spa',
    location: 'Beach',
    locationDetail: 'Beach',
    about:
    'The spa offers hydrotherapy pools, a Turkish hammam, steam and chromotherapy treatment, massages, facials, a wellness deck, beauty salon, and a fitness center.',
    images: _pool,
    schedule: const [
      ScheduleRow(days: 'Mon-Sun', hours: '8:00 AM-11:00 PM'),
    ],
  );
}