import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/people_places_models.dart';

class PeoplePlacesData {
  PeoplePlacesData._();

  // Attractions er placeholder image (real photo pele replace hobe)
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

  // Figma te 8 ta, prothom 4 ta er nam/text Figma theke, baki 4 ta placeholder
  static List<AttractionItem> get attractions => [
    AttractionItem(
      title: 'Cancun Underwater Museum',
      summary:
      'Dive into an underwater art gallery with over 500 sculptures, promoting coral reef conservation.',
      detail:
      'Dive into an underwater art gallery with over 500 sculptures, promoting coral reef conservation.',
      image: _pool[0],
      mapQuery: 'Cancun Underwater Museum',
    ),
    AttractionItem(
      title: 'Chichen Itza',
      summary:
      'Step back in time at this iconic Mayan archaeological site, home to the legendary El Castillo pyramid.',
      detail:
      'Step back in time at this iconic Mayan archaeological site, home to the legendary El Castillo pyramid.',
      image: _pool[1],
      mapQuery: 'Chichen Itza',
    ),
    AttractionItem(
      title: 'Xplor Park',
      summary:
      'An exhilarating adventure park with zip-lines, underground rivers, and amphibious vehicles for thrill-seekers.',
      detail:
      'An exhilarating adventure park with zip-lines, underground rivers, and amphibious vehicles for thrill-seekers.',
      image: _pool[2],
      mapQuery: 'Xplor Park',
    ),
    AttractionItem(
      title: 'Xcaret Park',
      summary:
      'A spectacular eco-archaeological park that celebrates Mexican culture and nature.',
      detail:
      'A spectacular eco-archaeological park that celebrates Mexican culture and nature, with underground rivers, shows, and wildlife.',
      image: _pool[3],
      mapQuery: 'Xcaret Park',
    ),
    AttractionItem(
      title: 'Tulum Ruins',
      summary: 'Clifftop Mayan ruins overlooking the Caribbean Sea.',
      detail: 'Clifftop Mayan ruins overlooking the Caribbean Sea.',
      image: _pool[4],
      mapQuery: 'Tulum Archaeological Zone',
    ),
    AttractionItem(
      title: 'Xel-Há Park',
      summary: 'A natural aquarium for snorkeling, swimming and relaxing.',
      detail: 'A natural aquarium for snorkeling, swimming and relaxing.',
      image: _pool[5],
      mapQuery: 'Xel-Ha Park',
    ),
    AttractionItem(
      title: 'Isla Mujeres',
      summary: 'A laid-back island with beautiful beaches and clear water.',
      detail: 'A laid-back island with beautiful beaches and clear water.',
      image: _pool[6],
      mapQuery: 'Isla Mujeres',
    ),
    AttractionItem(
      title: 'Cenote Ik Kil',
      summary: 'A famous sacred cenote with hanging vines and clear water.',
      detail: 'A famous sacred cenote with hanging vines and clear water.',
      image: _pool[7],
      mapQuery: 'Cenote Ik Kil',
    ),
  ];
}