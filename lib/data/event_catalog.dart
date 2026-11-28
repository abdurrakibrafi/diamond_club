import 'package:diamond_club/config/casa_nizuc_images.dart';
import 'package:diamond_club/config/guettaway_images.dart';
import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/config/reserve_images.dart';
import 'package:diamond_club/data/casa_nizuc_data.dart';
import 'package:diamond_club/data/guettaway_data.dart';
import 'package:diamond_club/data/models/content_models.dart';
import 'package:diamond_club/data/models/event_detail_models.dart';
import 'package:diamond_club/data/people_places_data.dart';
import 'package:diamond_club/data/reserve_data.dart';
import 'package:diamond_club/data/resort_pages_data.dart';

/// Event Details screen er data. Tin ta event: Reserve, Gold (Guettaway), Blue.
/// TODO: API ready hole ei pura file API response diye replace hobe.
class EventCatalog {
  EventCatalog._();

  /// Gold ar Blue er stay card ratio (Figma: 339 x 173)
  static const double _wideStayRatio = 339 / 173;

  static const String _screenSubtitle = 'Our most exclusive Passover experience';

  static const List<String> _pool = [
    ImagesLink.programReserve,
    ImagesLink.kanai_resort,
    ImagesLink.edition_resort,
    ImagesLink.entertainment,
    ImagesLink.kid_program,
    ImagesLink.scholars,
    ImagesLink.chefs,
    ImagesLink.kosher_supervision,
    ImagesLink.attractions,
  ];

  /// St. Regis Kanai Resort er tile image (label -> image). Web er moto.
  /// Dining tile er image web er page e pai ni, tai age er-ta.
  static const Map<String, String> _stRegisTileImages = {
    'Rooms & Suits': ReserveImages.stRegisRooms,
    'Dining': ImagesLink.dining,
    'Pools & Beach': ReserveImages.stRegisPools,
    'Wellness & Fitness': ReserveImages.stRegisWellness,
    'Spa': ReserveImages.stRegisSpa,
    'Gallery': ReserveImages.stRegisGallery,
  };

  /// The Edition Resort er tile image (label -> image). Web er moto.
  static const Map<String, String> _editionTileImages = {
    'Rooms & Suits': ReserveImages.editionRooms,
    'Dining': ImagesLink.edi_dining,
    'Pools & Beach': ReserveImages.editionPools,
    'Spa': ReserveImages.editionSpa,
    'Wellness & Fitness': ReserveImages.editionWellness,
    'Gallery': ReserveImages.editionGallery,
  };

  /// Waldorf Astoria Riviera Maya er tile image (label -> image).
  /// Rooms / Dining / Pools / Spa: web er prothom photo.
  static Map<String, String> get _waldorfTileImages => {
    'Rooms & Suits': ResortPagesData.waldorfRooms.first.thumbnail,
    'Dining': ResortPagesData.waldorfDining.first.thumbnail,
    'Pools & Beach': ResortPagesData.waldorfPools.first.thumbnail,
    'Spa': ResortPagesData.waldorfSpa!.thumbnail,
    'Wellness & Fitness':
        ResortPagesData.waldorfWellness.first.items.first.image,
    'Gallery': ImagesLink.waldorf_gallery,
  };

  /// Park Hyatt Riviera Maya er tile image (label -> image).
  /// Rooms / Dining / Pools / Spa: web er prothom photo.
  static Map<String, String> get _parkHyattTileImages => {
    'Rooms & Suits': ResortPagesData.parkHyattRooms.first.thumbnail,
    'Dining': ResortPagesData.parkHyattDining.first.thumbnail,
    'Pools & Beach': ResortPagesData.parkHyattPools.first.thumbnail,
    'Spa': ResortPagesData.parkHyattSpa!.thumbnail,
    'Wellness & Fitness':
        ResortPagesData.parkHyattWellness.first.items.first.image,
    'Gallery': ImagesLink.park_gallery,
  };

  /// Casa Nizuc er tile image (label -> image). Web er "Discover Casa Nizuc" section er moto.
  static const Map<String, String> _nizucTileImages = {
    'Rooms & Suits': CasaNizucImages.roomKingBalcony,
    'Dining': CasaNizucImages.diningMayim,
    'Pools & Beach': CasaNizucImages.pool,
    'Wellness & Fitness': CasaNizucImages.gallery27,
    'Gallery': CasaNizucImages.gallery00,
  };

  // St. Regis: Spa Wellness er pore (Figma order)
  static const List<String> _reserveTiles = [
    'Rooms & Suits',
    'Dining',
    'Pools & Beach',
    'Wellness & Fitness',
    'Spa',
    'Gallery',
  ];

  // Edition ar Park Hyatt: Spa Wellness er age (Figma order)
  static const List<String> _editionTiles = [
    'Rooms & Suits',
    'Dining',
    'Pools & Beach',
    'Spa',
    'Wellness & Fitness',
    'Gallery',
  ];

  // Waldorf Astoria ar Casa Nizuc: Spa nei (Figma order)
  static const List<String> _goldTiles = [
    'Rooms & Suits',
    'Dining',
    'Pools & Beach',
    'Wellness & Fitness',
    'Gallery',
  ];

  /// Resort tile gulo toiri kore.
  /// - [images] te label thakle oi image
  /// - na thakle [fallback] (resort er nijer image, placeholder)
  /// - [fallback] o na thakle _pool theke
  static List<ImageTile> _tiles(
      List<String> labels,
      int shift, {
        Map<String, String>? images,
        String? fallback,
      }) {
    return List.generate(
      labels.length,
          (i) => ImageTile(
        label: labels[i],
        image: images?[labels[i]] ??
            fallback ??
            _pool[(i + shift) % _pool.length],
      ),
    );
  }

  /// Reserve er "Program" + "Dining" section (web: Entertainment, Kids Program,
  /// Scholars & Cantor, Celebrity Chefs, Kosher Supervision)
  static List<ImageTile> get _reserveExperiences => [
    ImageTile(
      label: 'Entertainment',
      image: ReserveImages.programEntertainment,
    ),
    ImageTile(label: 'Kids Program', image: ReserveImages.programKids),
    ImageTile(
      label: 'Scholars & Cantor',
      image: ReserveImages.programScholars,
    ),
    ImageTile(label: 'Celebrity Chefs', image: ReserveImages.chefRogoff),
    ImageTile(
      label: 'Kosher Supervision',
      image: ReserveImages.kosherSupervision,
    ),
  ];

  static List<ImageTile> get _reserveExplore => [
    ImageTile(
      label: 'Attractions',
      image: ReserveImages.exploreAttractions,
    ),
  ];

  /// Gold er "Programs" section (Figma order, Spa shoho)
  static List<ImageTile> get _goldPrograms => [
    ImageTile(
      label: 'Entertainment',
      image: ReserveImages.programEntertainment, // web: entertainment header
    ),
    ImageTile(label: 'Kids Program', image: GuettawayImages.kidsProgram),
    ImageTile(label: 'Spa', image: ImagesLink.spa),
    ImageTile(label: 'Kosher Supervision', image: _pool[7]),
    ImageTile(label: 'Chefs', image: _pool[6]),
    ImageTile(label: 'Scholars', image: ReserveImages.programScholars), // web: scholars header
  ];

  /// Blue er "Program" section (web: Entertainment, Kids Program, Scholars)
  static List<ImageTile> get _blueTiles => [
    ImageTile(
      label: 'Entertainment',
      image: CasaNizucImages.programEntertainment,
    ),
    ImageTile(label: 'Kids Program', image: CasaNizucImages.programKids),
    ImageTile(label: 'Scholars', image: CasaNizucImages.programScholars),
  ];

  /// Guettaway er "Attractions" tile (web: attractions header image)
  static List<ImageTile> get _goldExplore => [
    ImageTile(label: 'Attractions', image: GuettawayImages.attractionsHeader),
  ];


  /// Blue er "Local Attractions" section (web: Local Attractions, Beach Club, La Aldea)
  static List<ImageTile> get _blueExplore => [
    ImageTile(
      label: 'Attractions',
      image: CasaNizucImages.exploreAttractions,
    ),
    ImageTile(label: 'Beach Club', image: CasaNizucImages.beachClub),
    ImageTile(label: 'La Aldea', image: CasaNizucImages.laAldea),
  ];

  static EventDetailModel forProgram(ProgramModel? program) {
    final title = (program?.title ?? '').toLowerCase();

    if (title.contains('guettaway')) return _gold(program!);
    // Web e "Diamond Blue by DCV" er notun nam "Casa Nizuc by DCV"
    if (title.contains('casa nizuc') || title.contains('blue')) {
      return _blue(program!);
    }
    return _reserve(program);
  }

  // ---------------- Diamond Club Reserve ----------------
  static EventDetailModel _reserve(ProgramModel? program) {
    return EventDetailModel(
      title: program?.title ?? 'Diamond Club Reserve',
      subtitle: ReserveData.subtitle,
      heroImage: ReserveImages.eventHero,
      brochureUrl:
          'https://diamond-club-main.vercel.app/brochures/diamond-club-reserve.pdf',
      partners: const ['ST.REGIS', 'PASSOVER 2027', 'EDITION'],
      highlights: const [
        'The highest level of luxury accommodations',
        'Exclusive service & personalized attention',
        'Premium dining & signature experience',
        'Limited availability',
      ],
      about: ReserveData.about,
      stays: [
        ResortModel(
          name: 'The St. Regis Kanai Resort',
          heroImage: ReserveImages.stayStRegis, // stay card er image
          detailHeroImage: ReserveImages.stRegisHero, // resort details hero
          sections: _tiles(
            _reserveTiles,
            0,
            images: _stRegisTileImages,
          ),
          rooms: ResortPagesData.stRegisRooms,
          dining: ResortPagesData.stRegisDining,
          pools: ResortPagesData.stRegisPools,
          wellness: ResortPagesData.stRegisWellness,
          spa: ResortPagesData.stRegisSpa,
        ),
        ResortModel(
          name: 'The Edition Resort',
          heroImage: ReserveImages.stayEdition, // stay card er image
          detailHeroImage: ReserveImages.editionHero, // resort details hero
          sections: _tiles(
            _editionTiles,
            4,
            images: _editionTileImages,
          ),
          rooms: ResortPagesData.editionRooms,
          dining: ResortPagesData.editionDining,
          pools: ResortPagesData.editionPools,
          wellness: ResortPagesData.editionWellness,
          spa: ResortPagesData.editionSpa,
        ),
      ],
      experiences: _reserveExperiences,
      explore: _reserveExplore,
      scholars: ReserveData.scholars,
      entertainment: ReserveData.entertainment,
      kidsPrograms: ReserveData.kidsPrograms,
      attractions: ReserveData.attractions,
    );
  }

  // ---------------- Guettaway (A Diamond Club Production) ----------------
  static EventDetailModel _gold(ProgramModel program) {
    return EventDetailModel(
      title: program.title,
      subtitle: program.subtitle,
      heroImage: GuettawayImages.hero,
      brochureUrl:
          'https://diamond-club-main.vercel.app/brochures/guettaway-pesach-2027-info-book.pdf',
      // Experiences screen er heading
      experiencesScreenTitle: 'Guettaway',
      experiencesScreenSubtitle: 'A Diamond Club Production',
      partners: const ['PARK HYATT', 'PASSOVER 2027', 'WALDORF ASTORIA'],
      highlights: GuettawayData.highlights,
      about: GuettawayData.about,
      stays: [
        ResortModel(
          name: 'Waldorf Astoria Riviera Maya',
          heroImage: GuettawayImages.stayWaldorf, // stay card er image (web)
          detailHeroImage: ImagesLink.waldorf_top_image, // resort details hero
          sections: _tiles(
            _editionTiles, // web e Waldorf er Spa ache
            0,
            images: _waldorfTileImages,
            fallback: ImagesLink.waldorf_astoria,
          ),
          rooms: ResortPagesData.waldorfRooms,
          dining: ResortPagesData.waldorfDining,
          pools: ResortPagesData.waldorfPools,
          wellness: ResortPagesData.waldorfWellness,
          spa: ResortPagesData.waldorfSpa,
        ),
        ResortModel(
          name: 'Park Hyatt Riviera Maya',
          heroImage: GuettawayImages.stayParkHyatt, // stay card er image (web)
          detailHeroImage: ImagesLink.park_top_image, // resort details hero
          sections: _tiles(
            _editionTiles,
            0,
            images: _parkHyattTileImages,
            fallback: ImagesLink.park_hyatt,
          ),
          rooms: ResortPagesData.parkHyattRooms,
          dining: ResortPagesData.parkHyattDining,
          pools: ResortPagesData.parkHyattPools,
          wellness: ResortPagesData.parkHyattWellness,
          spa: ResortPagesData.parkHyattSpa,
        ),
      ],
      stayAspectRatio: _wideStayRatio,
      experiencesTitle: 'Programs',
      experiences: _goldPrograms,
      explore: _goldExplore,
      scholars: GuettawayData.scholars,
      entertainment: GuettawayData.entertainment,
      kidsPrograms: GuettawayData.kidsPrograms,
      attractions: GuettawayData.attractions,
    );
  }

  // ---------------- Casa Nizuc by DCV (age: Diamond Blue by DCV) ----------------
  static EventDetailModel _blue(ProgramModel program) {
    return EventDetailModel(
      title: program.title,
      subtitle: program.subtitle,
      heroImage: ImagesLink.casaNizucHero, // web: programs/blue hero
      // Experiences screen er heading
      experiencesScreenTitle: 'Casa Nizuc by DCV',
      experiencesScreenSubtitle: _screenSubtitle,
      partners: const ['CASA NIZUC', 'MARRIOTT BONVOY'],
      highlights: const [
        'Full Diamond Club Passover experience',
        'Beautiful resort & excellent dining',
        'Family-friendly atmosphere',
        'Most accessible price point',
      ],
      // web: programs/blue/about
      about: const [
        'Introducing Casa Nizuc by DCV',
        'Passover 2027 | Cancun, Mexico',
        'The Diamond Club Tradition. A Fresh New Experience.',
        'For years, Diamond Club Vacations has been recognized for creating exceptional Passover experiences at some of the Caribbean\'s most prestigious resorts. Our reputation has been built on outstanding hospitality, exceptional kosher cuisine, personalized service, and a commitment to making every guest feel at home.',
        'Over the years, many have asked whether we could bring that same dedication to quality and hospitality to a more accessible Passover experience.',
        'Casa Nizuc by DCV is our answer.',
        'A fresh concept designed around what matters most: beautiful accommodations, outstanding dining, warm hospitality, and exceptional value.',
        'Welcome to Casa Nizuc',
        'For Passover 2027, we\'re delighted to introduce Casa Nizuc Resort, part of Marriott Bonvoy\'s Tribute Portfolio collection, located in Cancun\'s beautiful Nizuc area.',
        'With contemporary accommodations, distinctive dining venues, inviting rooftop spaces, and an exclusive beach club just a five-minute walk away, Casa Nizuc offers a refreshing blend of relaxation, entertainment, and Caribbean charm.',
        'From leisurely mornings by the water to memorable evenings with family and friends, every day offers something to enjoy.',
        'A Passover Experience Designed Around You',
        'At Casa Nizuc, we focus on the elements that make a vacation truly special.',
        'Enjoy a diverse culinary experience featuring multiple kosher dining venues, delicious holiday meals, and attentive service. Our thoughtfully planned program also includes entertainment, engaging activities, and a professionally organized children\'s program designed to keep our younger guests smiling throughout their stay.',
        'Whether you\'re relaxing at the beach club, enjoying our rooftop atmosphere, or celebrating the holiday surrounded by family and friends, Casa Nizuc brings together everything you need for a wonderful Passover getaway.',
        'The Diamond Club Difference',
        'What makes Casa Nizuc special is the experience and personal attention behind it.',
        'Backed by the expertise of Diamond Club Vacations, our dedicated team brings years of hospitality experience, culinary excellence, and a genuine passion for creating unforgettable vacations.',
        'Our philosophy is simple: exceptional hospitality should be about how you\'re treated, not how much you spend.',
        'We look forward to welcoming you and your family to Casa Nizuc for Passover 2027.',
        'Casa Nizuc by DCV: Exceptional Hospitality. Extraordinary Value.',
        'Warmest regards,\nDCV & The Casa Nizuc Team',
      ],
      stays: [
        ResortModel(
          name: 'Casa Nizuc',
          // stay card ar resort details hero: web er Casa Nizuc hero image
          heroImage: CasaNizucImages.hero,
          detailHeroImage: CasaNizucImages.hero,
          sections: _tiles(
            _goldTiles,
            0,
            images: _nizucTileImages,
            fallback: CasaNizucImages.hero,
          ),
          rooms: ResortPagesData.casaNizucRooms,
          dining: ResortPagesData.casaNizucDining,
          pools: ResortPagesData.casaNizucPools,
          wellness: ResortPagesData.casaNizucWellness,
        ),
      ],
      stayAspectRatio: _wideStayRatio,
      experiencesTitle: 'Programs',
      experiences: _blueTiles,
      explore: _blueExplore,
      scholars: PeoplePlacesData.nizucScholars,
      entertainment: CasaNizucData.entertainment,
      kidsPrograms: CasaNizucData.kidsPrograms,
      attractions: CasaNizucData.attractions,
    );
  }
}