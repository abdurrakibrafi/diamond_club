import 'package:diamond_club/config/cn_images.dart';
import 'package:diamond_club/data/models/dining_models.dart';
import 'package:diamond_club/data/resort_pages_data.dart';
import 'package:diamond_club/feature/casa_nizuc/cn_models.dart';
import 'package:diamond_club/feature/weddings/weddings_screen.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

/// Casa Nizuc section er sob page. Text ar price web theke hubohu:
/// https://diamond-club-main.vercel.app/casa-nizuc (+ /about, /overview,
/// /dining, /gkde, /shabbat, /calendar, /events)
class CnData {
  CnData._();

  static const String marriottUrl =
      'https://www.marriott.com/en-us/hotels/cunan-casa-nizuc-a-tribute-portfolio-resort/overview/';

  // Page key (route argument)
  static const String home = 'home';
  static const String about = 'about';
  static const String overview = 'overview';
  static const String dining = 'dining';
  static const String gkde = 'gkde';
  static const String shabbat = 'shabbat';
  static const String calendar = 'calendar';
  static const String events = 'events';

  /// Hub er upore section nav (web er menu): label -> action
  static List<(String, void Function())> get nav => [
        ('About', () => open(about)),
        ('Overview', () => open(overview)),
        ('Rooms & Resort', openRooms),
        ('Kosher Dining', () => open(dining)),
        ('GKDE', () => open(gkde)),
        ('Shabbat', () => open(shabbat)),
        ('Experiences', () => open(calendar)),
        ('Events', () => open(events)),
      ];

  // ---------------------------------------------------------------- actions

  static void open(String key) =>
      Get.toNamed(AppRoutes.CASANIZUC, arguments: key, preventDuplicates: false);

  static void openRooms() =>
      Get.toNamed(AppRoutes.ROOMSSUITS, arguments: ResortPagesData.casaNizucRooms);

  /// Web er restaurant nam theke app er restaurant details (resort data)
  static void openRestaurant(String name) {
    final key = _plain(name.split(' ').first);
    RestaurantModel? match;
    for (final r in ResortPagesData.casaNizucDining) {
      if (_plain(r.name).startsWith(key)) {
        match = r;
        break;
      }
    }
    if (match != null) {
      Get.toNamed(AppRoutes.RESTAURANTDETAILS, arguments: match);
    } else {
      open(dining);
    }
  }

  static String _plain(String s) => s
      .toLowerCase()
      .replaceAll('â', 'a')
      .replaceAll('ê', 'e')
      .replaceAll('é', 'e');

  static void bookStay() =>
      launchUrl(Uri.parse(marriottUrl), mode: LaunchMode.externalApplication);

  /// GKDE / Shabbat / table reservation: web e online booking ekhono nai,
  /// tai Contact Us e pathai
  static void reserve() => Get.toNamed(AppRoutes.CONTACT);

  static void openWeddings() => Get.to(() => const WeddingsScreen());

  // ---------------------------------------------------------------- pages

  static CnPageModel page(String key) => switch (key) {
        about => _about,
        overview => _overview,
        dining => _dining,
        gkde => _gkde,
        shabbat => _shabbat,
        calendar => _calendar,
        events => _events,
        _ => _home,
      };

  static const _gkdePrices = CnPrices(
    rows: [
      CnPrice('Adults', '\$200', 'per day'),
      CnPrice('Children 3–12', '\$100', 'per day'),
      CnPrice('Ages 0–2', '\$35', 'per day'),
    ],
    note:
        'Friday Shabbat dinner and late-booking supplements may apply. Hotel accommodations are booked separately.',
  );

  static const _shabbatPrices = CnPrices(
    rows: [
      CnPrice('Adults', '\$250', 'package'),
      CnPrice('Children 3–12', '\$125', 'package'),
      CnPrice('Ages 0–2', '\$35', 'package'),
    ],
    note: 'Hotel accommodations are separate.',
  );

  // /casa-nizuc
  static CnPageModel get _home => CnPageModel(
        title: 'Casa Nizuc',
        subtitle: 'A New Standard in Kosher Hospitality',
        heroImage: CnImages.heroWide,
        showNav: true,
        blocks: [
          CnCard(
            image: CnImages.towerDay,
            title: 'Hotel Accommodations',
            body: 'Book your stay.',
            actionLabel: 'View rooms & suites',
            onTap: openRooms,
          ),
          CnCard(
            image: CnImages.gkdeDining,
            title: 'Gourmet Kosher Dining Experience',
            body: 'Reserve your daily Gourmet Kosher Dining Experience (GKDE).',
            actionLabel: 'Reserve GKDE',
            onTap: () => open(gkde),
          ),
          CnCard(
            image: CnImages.ashanRender,
            title: 'Shabbat Experience',
            body: 'Book a Friday–Sunday Shabbat dining package.',
            actionLabel: 'Reserve Shabbat',
            onTap: () => open(shabbat),
          ),
          CnCard(
            image: CnImages.diningZait,
            title: 'Restaurant',
            body:
                'Book Ashan, Mayim, Zait or another participating restaurant.',
            actionLabel: 'Book a table',
            onTap: () => open(dining),
          ),
          CnCard(
            image: CnImages.ofekRooftop,
            title: 'Ofek Rooftop',
            body: 'Explore and reserve rooftop dining experiences.',
            actionLabel: 'Reserve experience',
            onTap: () => openRestaurant('Ofek'),
          ),
          CnCard(
            image: CnImages.eventsChandeliers,
            title: 'Private Events',
            body: 'Weddings, mitzvahs, celebrations, and groups.',
            actionLabel: 'Request a proposal',
            onTap: () => open(events),
          ),
          const CnSection(
            eyebrow: 'About Casa Nizuc',
            title:
                'More Than a Stay. A Complete Kosher Hospitality Experience.',
            paragraphs: [
              'Casa Nizuc, a Tribute Portfolio Resort by Marriott in Cancún, combines upscale resort accommodations with a thoughtfully developed kosher hospitality program.',
              'Discover kosher restaurants, dedicated Shabbat experiences, a curated dining package, and opportunities for family getaways and private celebrations.',
            ],
          ),
          CnButton('View complete resort overview', () => open(overview),
              outlined: true),
          const CnImage(CnImages.towerDay),
          const CnSection(
            eyebrow: 'Our signature culinary experience',
            title: 'Gourmet Kosher Dining Experience',
            paragraphs: [
              'Discover a curated kosher dining program with varied restaurant concepts and a convenient daily package.',
            ],
          ),
          _gkdePrices,
          CnButton('Reserve GKDE', () => open(gkde)),
          const CnImage(CnImages.gkdeDining),
          const CnSection(
            eyebrow: 'Individual reservations',
            title: 'Explore Our Kosher Restaurants',
            paragraphs: [
              'Every restaurant has its own information page and a clear booking action.',
            ],
          ),
          for (final r in _restaurantsShort)
            CnCard(
              image: r.$1,
              title: r.$2,
              badge: 'Kosher',
              body: r.$3,
              actionLabel: r.$4,
              onTap: () => openRestaurant(r.$2),
            ),
          const CnSection(
            eyebrow: 'Friday through Sunday',
            title: 'Shabbat, the Way It Should Feel.',
            paragraphs: [
              'Thoughtfully prepared kosher meals, Kiddush, services, and warm hospitality.',
            ],
          ),
          _shabbatPrices,
          CnButton('Learn more', () => open(shabbat)),
          const CnImage(CnImages.ashanRender),
          const CnSection(
            eyebrow: 'Resort & destination',
            title: 'More to Discover',
          ),
          const CnCard(
            image: CnImages.beachClubMap,
            title: 'Beach Club & La Aldea',
            body:
                'A guest-exclusive beach club is planned for March 2027, approximately a five-minute walk from the resort. Nearby La Aldea shopping, dining, and entertainment is planned for April 2027.\n\nLa Aldea dining is not kosher. Opening dates are subject to change.',
          ),
          CnCard(
            image: CnImages.towerNight,
            eyebrow: 'Calendar of Events',
            title: 'Every holiday. Full programming. All inclusive.',
            body:
                'Four times a year, Casa Nizuc becomes a complete kosher holiday program. All-inclusive extended packages are available to pre-book now.',
            actionLabel: 'View the calendar',
            onTap: () => open(calendar),
          ),
          CnCard(
            image: CnImages.eventsChandeliers,
            eyebrow: 'Events & Celebrations',
            title: 'Extraordinary Moments. Beautifully Celebrated.',
            body:
                'Destination weddings, bar and bat mitzvahs, family celebrations, and corporate or group events, with customized kosher hospitality arrangements.',
            actionLabel: 'Explore events & request a proposal',
            onTap: () => open(events),
          ),
          const CnSection(
            eyebrow: 'Your next step',
            title: 'Ready to Experience Casa Nizuc?',
            paragraphs: [
              'Hotel rooms are booked through Marriott. Kosher dining, Shabbat, restaurant tables, and private events use their own reservation paths.',
            ],
          ),
          const CnButton('Book your stay', bookStay),
        ],
      );

  /// (image, name, short text, action)
  static const List<(String, String, String, String)> _restaurantsShort = [
    (CnImages.diningAshan, 'Ashan Steakhouse', 'Signature meat dining.',
        'Reserve a table'),
    (CnImages.mayimBuffet, 'Mayim Dairy', 'Breakfast and lunch.',
        'Reserve a table'),
    (CnImages.diningZait, 'Zait Mediterranean', 'Mediterranean dining.',
        'Reserve a table'),
    (CnImages.diningOfek, 'Ofek Rooftop',
        'Rooftop tapas and sushi experiences.', 'Reserve an experience'),
    (CnImages.diningNoam, 'Noam Coffee Shop', 'Coffee and light bites.',
        'View menu / reservations'),
  ];

  // /casa-nizuc/about
  static CnPageModel get _about => CnPageModel(
        title: 'More Than a Stay.',
        subtitle: 'A Complete Kosher Hospitality Experience.',
        heroImage: CnImages.towerDay,
        blocks: [
          const CnSection(
            eyebrow: 'Discover Casa Nizuc',
            title:
                'More Than a Stay. A Complete Kosher Hospitality Experience.',
            paragraphs: [
              'Casa Nizuc is a distinctive Tribute Portfolio Resort by Marriott in Cancún, bringing together stylish resort accommodations and a thoughtfully developed kosher hospitality experience.',
            ],
          ),
          CnCard(
            image: CnImages.roomSuiteLiving,
            eyebrow: '01',
            title: 'Accommodations & Resort Amenities',
            body:
                'Stylish rooms and suites, resort pools, public spaces, and the convenience of booking accommodations through Marriott Bonvoy. Hotel reservations are separate from kosher dining packages.',
            actionLabel: 'View rooms & suites',
            onTap: openRooms,
          ),
          CnCard(
            image: CnImages.diningAshan,
            eyebrow: '02',
            title: 'Gourmet Kosher Dining',
            body:
                'Ashan Steakhouse, Mayim Dairy, Zait Mediterranean, Ofek Rooftop, and Noam Coffee Shop. Explore individual venues or the signature daily GKDE package.',
            actionLabel: 'Explore dining',
            onTap: () => open(dining),
          ),
          CnCard(
            image: CnImages.ashanRender,
            eyebrow: '03',
            title: 'Shabbat & Jewish Hospitality',
            body:
                'Dedicated Friday–Sunday Shabbat dining with meals, Kiddush, services and warm hospitality. Book separately from the hotel room.',
            actionLabel: 'Shabbat at Casa Nizuc',
            onTap: () => open(shabbat),
          ),
          const CnCard(
            image: CnImages.beachClubMap,
            eyebrow: '04',
            title: 'Beach Club & Local Experiences',
            body:
                'Guest-exclusive beach club planned March 2027, approximately five minutes away on foot. La Aldea Nizuc shopping, non-kosher dining and entertainment planned April 2027.',
          ),
          CnCard(
            image: CnImages.eventsChandeliers,
            eyebrow: '05',
            title: 'Events, Holidays & Celebrations',
            body:
                'Special holiday programs and customized weddings, bar and bat mitzvahs, private celebrations and corporate gatherings.',
            actionLabel: 'Events & celebrations',
            onTap: () => open(events),
          ),
          const CnSection(
            title: 'Our Kosher Commitment',
            paragraphs: [
              'Program developed around Glatt, Chalak Beit Yosef, and Chalav Yisrael standards.',
            ],
          ),
          const CnButton('Book your stay', bookStay),
        ],
      );

  // /casa-nizuc/overview
  static CnPageModel get _overview => CnPageModel(
        title: 'Welcome to Casa Nizuc',
        subtitle: 'A New Standard in Resort Hospitality',
        heroImage: CnImages.towerNight,
        blocks: [
          const CnSection(
            title: 'Discover the Casa Nizuc Experience',
            paragraphs: [
              'Just 10 minutes from Cancun International Airport, Casa Nizuc introduces a refreshing new concept in upscale resort hospitality, bringing together stylish accommodations, an unprecedented variety of kosher dining options, vibrant entertainment, and an exciting collection of experiences in one remarkable destination.',
              'From exceptional culinary experiences maintained under the highest standards of Kashrut to inviting swimming pools, an exclusive beach club across the street, and the upcoming La Aldea Village, Casa Nizuc offers so much more than a traditional hotel stay.',
            ],
          ),
          const CnSection(title: 'One Destination. Endless Possibilities.'),
          CnCard(
            image: CnImages.gkdeDining,
            title: 'Gourmet Kosher Dining',
            body:
                'An unprecedented collection of kosher dining experiences, from a futuristic steakhouse to spectacular rooftop cuisine, dairy favorites, and more, all under the highest standards of Kashrut.',
            actionLabel: 'Explore more',
            onTap: () => open(dining),
          ),
          CnCard(
            image: CnImages.roomSuiteLiving,
            title: 'Accommodations',
            body:
                'Discover stylish rooms and suites thoughtfully designed for comfort, relaxation, and memorable stays in the Mexican Caribbean.',
            actionLabel: 'View rooms & suites',
            onTap: openRooms,
          ),
          const CnCard(
            image: CnImages.entrance,
            badge: 'Opening April 2027',
            title: 'La Aldea Village',
            body:
                'Discover an exciting village-style destination featuring shopping, dining, entertainment, and inviting social spaces, all within a vibrant architectural setting.',
          ),
          const CnCard(
            image: CnImages.beachClubMap,
            badge: 'Opening March 2027',
            title: 'Exclusive Beach Club',
            body:
                'Experience the beauty of the Caribbean at the exclusive Casa Nizuc Beach Club, conveniently located across the street from the resort.',
          ),
          CnCard(
            image: CnImages.towerNight,
            title: 'Entertainment & Experiences',
            body:
                "From rooftop gatherings to exciting entertainment and memorable activities, discover a destination where there's always something happening.",
            actionLabel: 'Explore more',
            onTap: () => open(calendar),
          ),
          const CnCard(
            image: CnImages.waterSlidePool,
            title: 'Pools & Relaxation',
            body:
                'Unwind in inviting swimming pools, enjoy the Caribbean sunshine, and discover welcoming spaces designed for relaxation and enjoyment.',
          ),
          CnCard(
            image: CnImages.passover,
            eyebrow: "What's Happening at Casa Nizuc",
            title: 'Passover at Casa Nizuc',
            subtitle: 'Pesach begins evening of Apr 21, 2027',
            body:
                "The Pesach program, perfected: a full kosher-for-Passover program with every meal, elegant Sedarim, scholars-in-residence, and kids' and teen programs.",
            actionLabel: 'Discover more',
            onTap: () => open(calendar),
          ),
          const CnSection(
            title: 'Your Getaway. Your Experience.',
            paragraphs: [
              "Whether you're planning a weekend escape, a family vacation, or a special holiday celebration, Casa Nizuc brings together exceptional dining, memorable experiences, and warm hospitality in one remarkable destination.",
            ],
          ),
          const CnButton('Book your stay', bookStay),
        ],
      );

  // /casa-nizuc/dining
  static CnPageModel get _dining => CnPageModel(
        title: 'Dining at Casa Nizuc',
        subtitle: 'A World of Flavors. One Extraordinary Destination.',
        heroImage: CnImages.diningZaitTerrace,
        blocks: [
          const CnSection(
            title: 'Discover Your Next Dining Experience',
            paragraphs: [
              "At Casa Nizuc, dining is more than a meal; it's an experience to discover.",
              'From sophisticated restaurants and breathtaking rooftop settings to relaxed cafés and casual poolside favorites, Casa Nizuc brings together an exciting collection of culinary destinations, each with its own distinctive character, atmosphere, and flavors.',
              "Whether you're planning a memorable evening, enjoying a leisurely breakfast, or looking for a casual bite between activities, there's something to suit every taste and occasion.",
              'Explore our restaurants, discover their menus, and reserve your table.',
            ],
          ),
          const CnSection(
            eyebrow: 'Distinctive Flavors. Memorable Experiences.',
            title: 'Explore Our Restaurants',
          ),
          for (final r in _restaurantsLong)
            CnCard(
              image: r.$1,
              badge: 'Kosher',
              eyebrow: r.$2,
              title: r.$3,
              subtitle: r.$4,
              body: r.$5,
              actionLabel: 'Explore ${r.$3.split(' ').first}',
              onTap: () => openRestaurant(r.$3),
            ),
          CnCard(
            image: CnImages.gkdeDining,
            eyebrow: 'Our signature culinary experience',
            title: 'Gourmet Kosher Dining Experience',
            body:
                'Five chef-driven kosher restaurants, every meal and every soft drink, for your entire stay. From \$200 per adult.',
            actionLabel: 'Explore GKDE',
            onTap: () => open(gkde),
          ),
          const CnSection(title: 'Casa Nizuc\nA World of Flavors Awaits'),
          const CnButton('Book your stay', bookStay),
        ],
      );

  /// (image, cuisine, name, tagline, description)
  static const List<(String, String, String, String, String)>
      _restaurantsLong = [
    (
      CnImages.diningAshan,
      'Steakhouse',
      'Ashan Steakhouse',
      'An Immersive Steakhouse Experience.',
      'Discover an extraordinary steakhouse where sophisticated cuisine meets a futuristic dining environment. Featuring exceptional cuts, inspired presentations, and a distinctive atmosphere, Ashan introduces an exciting new dimension to the steakhouse experience.',
    ),
    (
      CnImages.diningZait,
      'Mediterranean',
      'Zait Mediterranean',
      'Extraordinary Cuisine. Breathtaking Views.',
      'Perched on the 23rd floor, Zait offers a spectacular Mediterranean dining experience with breathtaking 360-degree panoramic views of the lagoon and Caribbean Sea. Discover inspired Mediterranean flavors in an extraordinary setting high above the destination.',
    ),
    (
      CnImages.mayimBuffet,
      'Dairy Restaurant',
      'Mayim Dairy',
      'A Fresh Approach to Dairy Dining.',
      'From delicious breakfasts to inviting dairy lunches, Mayim offers a welcoming setting to enjoy fresh flavors, beautifully prepared dishes, and relaxed dining throughout the day.',
    ),
    (
      CnImages.diningOfek,
      'Sushi & Tapas',
      'Ofek Rooftop',
      'Elevated Flavors. Rooftop Atmosphere.',
      'Discover a vibrant rooftop dining experience featuring creative sushi, flavorful tapas, and a contemporary atmosphere designed for memorable evenings.',
    ),
    (
      CnImages.diningNoam,
      'Coffee & Café',
      'Noam Coffee Shop',
      'Your Perfect Coffee Moment.',
      'Whether beginning the morning with a freshly brewed coffee, enjoying a delicious pastry, or taking a relaxing afternoon break, Noam offers an inviting café experience throughout the day.',
    ),
  ];

  // /casa-nizuc/gkde
  static CnPageModel get _gkde => CnPageModel(
        title: 'Gourmet Kosher Dining Experience',
        subtitle: 'From \$200 per adult · Book online and save 20%',
        heroImage: CnImages.gkdeDining,
        blocks: [
          const CnSection(
            paragraphs: [
              'All-inclusive, reimagined for the kosher traveler. Five chef-driven kosher restaurants, every meal and every soft drink, for your entire stay.',
            ],
          ),
          const CnChips([
            'Glatt Kosher',
            'Beit Yosef',
            'Chalav Yisroel',
            '5 Restaurants · 1 Plan',
          ]),
          const CnButton('Reserve your experience', reserve),
          const CnSection(
            eyebrow: 'The experience',
            title: 'Forget the buffet line and the wristband.',
            paragraphs: [
              'The Gourmet Kosher Dining Experience brings the ease of all-inclusive to a far more refined level: five distinct kosher restaurants, each with its own chef-driven menu, setting and certification, all included for the length of your stay.',
              'Sit down to a USDA Prime steak at dusk. Linger over a Mediterranean dinner twenty-three floors above the Caribbean. Start each morning with a fresh, abundant breakfast, and spend your afternoons with espresso, ice cream and ocean views. There is no bill to sign and no menu to price-check, just exceptional kosher cuisine wherever the day takes you.',
            ],
          ),
          const CnSection(
            eyebrow: 'Your restaurants',
            title: 'Five kitchens. One effortless stay.',
          ),
          for (final r in _gkdeRestaurants)
            CnCard(
              image: r.$1,
              eyebrow: r.$2,
              title: r.$3,
              subtitle: r.$4,
              badge: r.$5,
              body: r.$6,
              actionLabel: 'Explore ${r.$3}',
              onTap: () => openRestaurant(r.$3),
            ),
          const CnSection(
            eyebrow: 'A day at Casa Nizuc',
            title:
                "From first espresso to the last sunset, it's all taken care of.",
          ),
          const CnSteps([
            CnStep('Morning', 'Mayim',
                'Breakfast spread, live cooking station, tropical fruit.'),
            CnStep('Midday', 'Noam',
                'Espresso, a gourmet sandwich, ice cream for the beach.'),
            CnStep('Afternoon', 'Ofek',
                'Rooftop lounge, sky pool and bites as the sun drops.'),
            CnStep('Evening', 'Ashan or Zait',
                'Prime steak by candlelight, or dinner above the skyline.'),
          ]),
          const CnSection(
            eyebrow: "What's included",
            title: 'Everything on the table.',
          ),
          const CnBullets(
            [
              'Unlimited dining at all five kosher restaurants',
              'Breakfast, lunch, dinner and all-day snacks',
              'Specialty coffees, fresh juices and soft drinks',
              'Desserts, pastries and ice cream all day',
              'Access to the adults-only Ofek rooftop lounge',
              'Signature non-alcoholic drinks',
            ],
            title: 'Included for your entire stay',
          ),
          const CnFeatures([
            CnFeature(
              'Not included',
              'Alcoholic beverages, including wine, beer, spirits and cocktails. These are available à la carte throughout the resort, including selections from the Zait Wine Cave.',
            ),
          ]),
          const CnSection(
            eyebrow: 'Pricing',
            title: 'Reserve online and save 20%.',
            paragraphs: [
              'The same plan purchased at the front desk on arrival is 20% higher.',
            ],
          ),
          const CnPrices(
            rows: [
              CnPrice('Adult', '\$200', 'USD per day · online',
                  note: 'At the front desk: \$240'),
              CnPrice('Child', '\$80', 'USD per day · online',
                  note: 'At the front desk: \$96'),
            ],
            note: 'Use promo code GKDE2026',
          ),
          const CnButton('Book now · Code GKDE2026', reserve),
          const CnSection(eyebrow: 'Need to know', title: 'The details.'),
          const CnFacts([
            ('Availability', 'Exclusive to Casa Nizuc'),
            ('Families', 'Two-bedroom family suites available'),
            ('Promo code', 'GKDE2026'),
            ('Beverages', 'Soft drinks included. Alcohol à la carte.'),
            ('Ofek rooftop', 'Adults only'),
          ]),
          const CnFeatures([
            CnFeature('Make memories. Earn points.',
                'Join Marriott Bonvoy for free and earn points toward free nights.'),
          ]),
          const CnImage(CnImages.towerDay),
          const CnSection(
            title: 'Every meal, exceptional. Every detail, kosher.',
            paragraphs: [
              'Reserve the Gourmet Kosher Dining Experience today and live a full gastronomic escape at Casa Nizuc.',
            ],
          ),
          const CnButton('Book now · Code GKDE2026', reserve),
        ],
      );

  /// (image, eyebrow, name, concept, certification, description)
  static const List<(String, String, String, String, String, String)>
      _gkdeRestaurants = [
    (
      CnImages.ashanRender,
      '01 · Dinner',
      'Ashan',
      'Signature Steakhouse',
      'Glatt Kosher · Beit Yosef',
      'An evening of quiet luxury. Ashan serves USDA Prime cuts, cooked to order and paired with handcrafted appetizers and elegant sides, in a warm, intimate dining room built for long, unhurried dinners.',
    ),
    (
      CnImages.eventsChandeliers,
      '02 · 23rd floor · Dinner',
      'Zait',
      'Mediterranean Panoramic Restaurant',
      'Glatt Kosher · Beit Yosef',
      "Twenty-three floors above Cancún, Zait looks out over turquoise water and the glittering Hotel Zone skyline. The menu celebrates the Mediterranean: vibrant mezze, fire-kissed grills and fresh, sun-bright flavors. It is also home to Casa Nizuc's private Wine Cave.",
    ),
    (
      CnImages.mayimBuffet,
      '03 · Breakfast · Lunch · Dinner',
      'Mayim',
      'Contemporary Dairy Kitchen',
      'Chalav Yisroel',
      "Bright, airy and modern. Mornings bring an international breakfast spread with freshly baked pastries, a live cooking station, tropical Caribbean fruit and authentic Mexican favorites. Later in the day, Mayim serves fresh fish, hand-rolled pastas, gourmet salads, seasonal chef's creations and house-made desserts.",
    ),
    (
      CnImages.diningNoam,
      '04 · All day',
      'Noam',
      'Artisan Coffee House & Ice Cream Parlour',
      'Chalav Yisroel',
      'Your favorite stop, any time of day. Expertly pulled espresso, specialty coffees, fresh juices, flaky pastries, gourmet sandwiches and handcrafted ice cream, ready to enjoy on the terrace or take to the beach.',
    ),
    (
      CnImages.ofekBar,
      '05 · Rooftop · Adults only',
      'Ofek',
      'Rooftop Sky Pool & Lounge',
      'Glatt Kosher · Beit Yosef',
      "The resort's most exclusive address. A rooftop sky pool, private lounges, a curated bites menu and refreshing signature non-alcoholic drinks, all set against endless ocean views as the sun goes down.",
    ),
  ];

  // /casa-nizuc/shabbat
  static CnPageModel get _shabbat => CnPageModel(
        title: 'Shabbat, the way it should feel.',
        subtitle: 'A real Shabbat by the Caribbean.',
        heroImage: CnImages.ashanRender,
        blocks: [
          const CnSection(
            paragraphs: [
              'Services, meals, kiddush and rest – all arranged, all on site, every week.',
            ],
          ),
          const CnButton('Reserve your Shabbat Experience', reserve),
          const CnSection(
            title: 'Most resorts tolerate Shabbat. Casa Nizuc was built for it.',
            paragraphs: [
              'From candle lighting to Havdalah, everything you need is already in place: a synagogue in the building, Shabbat elevators, physical room keys and a kitchen that cooks for Shabbat the way your family does.',
              "You don't plan Shabbat here. You just keep it.",
            ],
          ),
          const CnFeatures([
            CnFeature('Shul in the building',
                'A dedicated synagogue, fully equipped with sefarim, steps from your room.'),
            CnFeature('Shabbat elevators',
                'Programmed to stop automatically, so you move through the hotel with ease.'),
            CnFeature('Physical room keys',
                'Every room has a traditional Shabbat key alongside the key card.'),
            CnFeature('Everything is kosher',
                'Every restaurant, bar and coffee shop. No need to ask which one is safe.'),
          ]),
          const CnSection(
            eyebrow: 'How Shabbat works here',
            title: 'From Friday afternoon to Motzei Shabbat',
          ),
          const CnSteps([
            CnStep('1 · Friday afternoon', 'Settle in',
                'Pick up your physical key, switch your room to Shabbat mode, and reserve your meals.'),
            CnStep('2 · Before sunset', 'Candle lighting',
                'A dedicated candle-lighting area in the lobby, with candles provided.'),
            CnStep('3 · Friday evening', 'Kabbalat Shabbat & Maariv',
                'Services in our on-site synagogue.'),
            CnStep('4 · Friday night', 'Shabbat dinner',
                'Kiddush, fresh challah and a festive dinner at Zait or Ashan.'),
            CnStep('5 · Shabbat morning', 'Shacharit & kiddush',
                'Davening and Torah reading, a kiddush and a Light & Cold breakfast.'),
            CnStep('6 · Shabbat day', 'Shabbat lunch',
                'A traditional, full-service lunch – then rest by the pool.'),
            CnStep('7 · Late afternoon', 'Seudah shlishit & Mincha',
                'A light third meal, then Mincha and Maariv as Shabbat ends.'),
            CnStep('8 · Motzei Shabbat', 'Havdalah',
                'Havdalah, then the restaurants and rooftop reopen for the night.'),
          ]),
          const CnSection(
            paragraphs: [
              'Weekly davening and meal times are available at the front desk and on WhatsApp.',
            ],
          ),
          const CnGallery([
            CnImages.eventsChandeliers,
            CnImages.gkdeDining,
            CnImages.ashanRender,
          ]),
          const CnSection(
            eyebrow: 'The Shabbat experience',
            title: 'A weekend of exceptional gastronomy',
            paragraphs: [
              'Our Shabbat dining honors tradition through a modern lens – one seamless experience from your first Friday-night toast to the final Shabbat meal.',
            ],
          ),
          const CnFeatures([
            CnFeature('Signature Shabbat dinner',
                'Kiddush, fresh challah and a festive menu. Choose Zait Mediterranean or Ashan Prime Steakhouse.',
                tag: 'Friday night'),
            CnFeature('“Light & Cold” breakfast',
                'A gentle start to the day before or after davening.',
                tag: 'Shabbat morning'),
            CnFeature('Traditional Shabbat lunch',
                'Full service in the same elegant setting as your Friday dinner – cholent, kugels and the dishes you grew up with.',
                tag: 'Shabbat day'),
          ]),
          const CnSection(
            paragraphs: [
              'A hybrid service that blends the abundance of a premier buffet with the personal touch of à la carte. Our chefs write a new menu every week.',
            ],
          ),
          const CnPrices(
            title: 'Shabbat Experience',
            rows: [
              CnPrice('Adults', '\$250', 'package'),
              CnPrice('Children 3–12', '\$125', 'package'),
              CnPrice('Ages 0–2', '\$35', 'package'),
            ],
            note:
                'Reserve by Thursday. GKDE guests: Shabbat meals are part of your package – just book your table. Hotel accommodations are separate.',
          ),
          const CnButton('Reserve now', reserve),
          const CnSection(
            eyebrow: 'Shabbat-ready by design',
            title: "We thought of everything, so you don't have to.",
          ),
          const CnFeatures([
            CnFeature('Physical Shabbat keys',
                'Every guest room offers a traditional key alongside the magnetic key card.'),
            CnFeature('Shabbat elevators',
                'Programmed to stop automatically throughout Shabbat and Yom Tov.'),
            CnFeature('Shabbat-ready rooms',
                'Electronic sensors switch to manual for a worry-free Shabbat.'),
            CnFeature('Shabbat night lights',
                'Shabbat-friendly night lights in every room.'),
            CnFeature('On-site synagogue',
                'A year-round space for prayer, fully equipped with sefarim for daily and Shabbat services.'),
            CnFeature('Manual washing stations',
                'At every restaurant and in common areas.'),
            CnFeature('Kosher wine cellar',
                'A curated cellar of kosher wines, poured at every restaurant and bar.'),
            CnFeature('Mikvah', 'An on-site mikvah is on its way.',
                tag: 'Coming soon'),
          ]),
          const CnImage(CnImages.towerNight),
          const CnQuote(
              '“Candles lit, the shul downstairs, the ocean outside. This is Shabbat the way it should feel.”'),
          const CnSection(
            eyebrow: 'Shabbat at Casa Nizuc',
            title: 'Good to know',
          ),
          const CnFeatures([
            CnFeature('Reserve your meals',
                'Book Friday night and Shabbat lunch by Thursday at the front desk, on WhatsApp or online.'),
            CnFeature('Your room for Shabbat',
                'Ask at check-in for your physical key and Shabbat mode – sensors switch to manual and night lights stay on.'),
            CnFeature('Kosher supervision',
                'Glatt Kosher Beit Yosef meat · Chalav Yisroel dairy.'),
            CnFeature('Motzei Shabbat',
                "Havdalah, then the restaurants reopen – and Ofek rooftop comes alive for the week's biggest night."),
          ]),
        ],
      );

  // /casa-nizuc/calendar
  static CnPageModel get _calendar => const CnPageModel(
        title: 'Calendar of Events',
        subtitle: 'Every holiday. Full programming. All inclusive.',
        heroImage: CnImages.towerNight,
        blocks: [
          CnSection(
            eyebrow: '2026–2027',
            title: 'Explore the Holidays',
          ),
          CnHolidays([
            CnHoliday('Passover', 'April 2027', CnImages.passover, 'Jewish'),
            CnHoliday('Sukkot', 'October 2027', CnImages.sukkot, 'Jewish'),
            CnHoliday('Winter Break', 'Winter 2026–27', CnImages.winterBreak,
                'School Breaks'),
            CnHoliday('Summer Vacation', 'Summer 2027',
                CnImages.summerVacation, 'School Breaks'),
            CnHoliday('Shavuot', 'June 2027', CnImages.shavuot, 'Jewish'),
            CnHoliday('Thanksgiving', 'Nov 25, 2027', CnImages.thanksgiving,
                'American'),
            CnHoliday('Rosh Hashanah', 'October 2027', CnImages.roshHashanah,
                'Jewish'),
            CnHoliday('Labor Day', 'Sep 6, 2027', CnImages.laborDay,
                'American'),
            CnHoliday('Chanukah', 'December 2027', CnImages.chanukah,
                'Jewish'),
            CnHoliday("Presidents' Day", 'Feb 15, 2027',
                CnImages.presidentsDay, 'American'),
            CnHoliday('Spring Break', 'Spring 2027', CnImages.springBreak,
                'School Breaks'),
            CnHoliday('Memorial Day', 'May 31, 2027', CnImages.memorialDay,
                'American'),
            CnHoliday('Purim', 'March 2027', CnImages.purim, 'Jewish'),
            CnHoliday('Independence Day', 'July 4, 2027',
                CnImages.independenceDay, 'American'),
            CnHoliday('Midwinter Break', 'February 2027',
                CnImages.midwinterBreak, 'School Breaks'),
            CnHoliday("New Year's", 'Jan 1, 2027', CnImages.newYears,
                'American'),
          ]),
          CnSection(
            title: 'Calendar of Events',
            paragraphs: [
              'Four times a year, Casa Nizuc becomes a complete kosher holiday program. All-inclusive extended packages are available to pre-book now.',
              'Shabbat and GKDE are here every week. The holiday seasons are bigger: every meal included, daily activities for every age and evenings worth staying up for. Book early, these seasons sell out first.',
            ],
          ),
          CnFacts([
            (
              'Season calendar 2026–2027',
              'All-inclusive extended packages available. Reserve early for the best suites.'
            ),
          ]),
          CnFeatures([
            CnFeature('All meals',
                'Every meal and Yom Tov feast, plus tea room and late-night snacks.'),
            CnFeature('Davening & learning',
                'Minyanim in our synagogue, scholars and daily shiurim.'),
            CnFeature(
                'Kids & teens', 'Supervised programs every day, by age group.'),
            CnFeature(
                'Entertainment', 'Live music, shows and themed nights.'),
            CnFeature('Excursions',
                'Chol Hamoed and day trips across the Riviera Maya.'),
            CnFeature('Resort life',
                "3 heated pools, beach club, Sky Court and kids' club."),
          ]),
          CnSection(title: 'Gallery'),
          CnGallery([
            CnImages.towerNight,
            CnImages.sukkotBar,
            CnImages.towerDay,
            CnImages.gallery31,
            CnImages.ashanRender,
            CnImages.diningZait,
            CnImages.eventsChandeliers,
            CnImages.gkdeDining,
          ]),
          CnButton('Request a quote', reserve),
        ],
      );

  // /casa-nizuc/events
  static CnPageModel get _events => CnPageModel(
        title: 'Extraordinary Moments.',
        subtitle: 'Beautifully Celebrated.',
        heroImage: CnImages.eventsChandeliers,
        blocks: [
          const CnSection(
            paragraphs: [
              'From intimate family gatherings to destination celebrations, Casa Nizuc brings together a distinctive Caribbean setting, personalized hospitality, and customized kosher culinary experiences.',
            ],
          ),
          const CnSection(
            eyebrow: 'Events & Celebrations',
            title: 'Events We Help Create',
          ),
          const CnFeatures([
            CnFeature('Destination Weddings',
                'Thoughtfully planned celebrations with kosher hospitality.'),
            CnFeature('Bar & Bat Mitzvahs',
                'Meaningful family milestones in Cancún.'),
            CnFeature('Private Celebrations',
                'Birthdays, anniversaries, and family gatherings.'),
            CnFeature('Corporate & Group Events',
                'Meetings, retreats, and group experiences.'),
          ]),
          const CnButton('Weddings & Destination Events', openWeddings,
              outlined: true),
          const CnSection(
            eyebrow: 'Plan your celebration',
            title: 'Request a Proposal',
            paragraphs: [
              'Tell us about your event and our events team will prepare a proposal for you.',
            ],
          ),
          const CnProposalForm(),
        ],
      );
}
