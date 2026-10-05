import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/people_places_models.dart';

class PeoplePlacesData {
  PeoplePlacesData._();

  // Photo ekhono pai ni, tai ei attraction gulor placeholder (real photo pele replace hobe)
  static const List<String> _pool = [
    ImagesLink.programReserve,
    ImagesLink.servicePassover,
    ImagesLink.serviceCasaNizuc,
    ImagesLink.serviceWeddings,
  ];

  // TODO: API theke ashbe
  static List<ScholarItem> get scholars => [
    ScholarItem(
      name: 'Rabbi Chanan Gordon',
      summary:
      'Rabbi Shalom Rubanowitz brings a unique blend of Los Angeles and Israeli Jewish influence to his rabbinics. He spent a number of years as a child...',
      detail:
      'Rabbi Shalom Rubanowitz brings a unique blend of Los Angeles and Israeli Jewish influence to his rabbinics. He spent a number of years as a child and teen studying in the holy cities of Tzefat and Jerusalem and was an active member of the Religious Zionist movement “Bnai-Akiva”.',
      image: ImagesLink.gordon,
    ),
    ScholarItem(
      name: 'Rabbi Michael Mizrahi',
      summary:
      'With 17 years of experience as a chazzan and Ba\'al Koreh in South Florida, Michael Mizrahi has earned...',
      detail:
      'With 17 years of experience as a chazzan and Ba\'al Koreh in South Florida, Michael Mizrahi has earned a reputation for inspiring, heartfelt prayer leadership.',
      image: ImagesLink.mizrahi,
    ),
  ];

  // Figma te 8 ta. Prothom 4 ta er nam/text/image Figma theke, baki 4 ta placeholder.
  static List<AttractionItem> get attractions => [
    AttractionItem(
      title: 'Cancun Underwater Museum',
      summary:
      'Dive into an underwater art gallery with over 500 sculptures, promoting coral reef conservation.',
      detail:
      'Dive into an underwater art gallery with over 500 sculptures, promoting coral reef conservation.',
      image: ImagesLink.underwater,
      mapQuery: 'Cancun Underwater Museum',
    ),
    AttractionItem(
      title: 'Chichen Itza',
      summary:
      'Step back in time at this iconic Mayan archaeological site, home to the legendary El Castillo pyramid.',
      detail:
      'Step back in time at this iconic Mayan archaeological site, home to the legendary El Castillo pyramid.',
      image: ImagesLink.chichen,
      mapQuery: 'Chichen Itza',
    ),
    AttractionItem(
      title: 'Xplor Park',
      summary:
      'An exhilarating adventure park with zip-lines, underground rivers, and amphibious vehicles for thrill-seekers.',
      detail:
      'An exhilarating adventure park with zip-lines, underground rivers, and amphibious vehicles for thrill-seekers.',
      image: ImagesLink.xplor_park,
      mapQuery: 'Xplor Park',
    ),
    AttractionItem(
      title: 'Xcaret Park',
      summary:
      'A spectacular eco-archaeological park that celebrates Mexican culture and nature.',
      detail:
      'A spectacular eco-archaeological park that celebrates Mexican culture and nature, with underground rivers, shows, and wildlife.',
      image: ImagesLink.xcaret_park,
      mapQuery: 'Xcaret Park',
    ),
  ];
}