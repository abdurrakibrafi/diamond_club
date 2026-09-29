import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/content_models.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class ExploreController extends GetxController {
  final List<ServiceModel> services = [
    ServiceModel(
      title: 'PASSOVER COLLECTION',
      subtitle: 'Three exceptional Passover experiences. One standard of excellence.',
      image: ImagesLink.servicePassover,
      showLogo: true,
    ),
    ServiceModel(
      title: '',
      subtitle: 'Year-round luxury kosher hospitality in the heart of Riviera Maya.',
      image: ImagesLink.serviceCasaNizuc,
      bottomCentered: true,
    ),
    ServiceModel(
      title: 'Weddings & Destination Events',
      subtitle: 'Extraordinary celebrations designed and produced by our expert team.',
      image: ImagesLink.serviceWeddings,
      bottomCentered: true,
    ),
    ServiceModel(
      title: 'Private Events',
      subtitle: 'Let us create your dream destination event',
      image: ImagesLink.servicePrivate,
      bottomGradientOnly: true,
    ),
  ];

  void onServiceTap(ServiceModel service) {
    // TODO: service details screen e navigate korbo
    debugPrint('Tapped: ${service.title}');
  }
}