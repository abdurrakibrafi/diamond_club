import 'package:diamond_club/config/guettaway_images.dart';
import 'package:diamond_club/config/reserve_images.dart';
import 'package:diamond_club/data/models/experience_models.dart';
import 'package:diamond_club/data/models/people_places_models.dart';

/// Guettaway (A Diamond Club Production) er content.
/// Source: https://diamond-club-main.vercel.app/offerings/passover-collection-2027/programs/guttaway
/// (+ /experiences/entertainment, kids-program, kids-day-camp, scholars, attractions)
class GuettawayData {
  GuettawayData._();

  static const List<String> highlights = [
    'Luxury accommodations & amenities',
    'Exceptional dining & entertainment',
    'Family-oriented programs',
    'Outstanding value',
  ];

  /// Web: "2 World-Class Resorts 1 Incredible Guettaway"
  static const List<String> about = [
    'For nearly a decade, the Bordeaux Group has been setting a distinctive standard for Pesach hospitality. As the group behind more than 20 kosher restaurants throughout the New York tri-state area and the creators of Pesach with Bordeaux and Guettaway, they bring a rich culinary legacy and a passion for unforgettable experiences.',
    'At the heart of it are Shai and Miriam Guetta, whose personal touch, exceptional dining, and warm, vibrant atmosphere have made Guettaway an experience guests return to year after year.',
    'More than exceptional food and hospitality, Guettaway is about a special community, familiar faces, unmistakable energy, and a Yom Tov atmosphere that feels both elevated and welcoming.',
    'This Pesach, everything you love about Guettaway is coming to the Riviera Maya, on a scale never before imagined.',
    'Two extraordinary resorts. The legendary Waldorf Astoria and Park Hyatt, brought together to create an unprecedented luxury Pesach destination, featuring the world’s first all-inclusive Park Hyatt experience.',
    'The same signature hospitality. The same exceptional culinary standards. The same vibrant energy and distinctive crowd that have become synonymous with Guettaway.',
    'The Guettaway Vision. Powered by Diamond Club Vacations.',
    'Behind this extraordinary production stands Diamond Club Vacations, one of the Caribbean’s most experienced luxury kosher resort operators, with a proven track record of transforming world-renowned resorts into exceptional Pesach destinations.',
    'With over a decade of experience, Diamond Club specializes in full-scale resort operations, sophisticated culinary infrastructure, large-scale productions, and personalized guest services. From managing hundreds of staff members and complex logistics to delivering exceptional dining and world-class entertainment, every detail is carefully orchestrated.',
    'Through longstanding relationships with leading international hotel brands and a deep-rooted presence in Mexico, Diamond Club brings the expertise, resources, and operational excellence required to seamlessly execute a production of this magnitude.',
    'Guettaway sets the tone. Diamond Club makes it seamless.',
    'Together, two leaders in their respective fields are creating an extraordinary Five Diamond Pesach experience across two iconic luxury resorts, with the unmistakable heart and soul of Guettaway.',
    'Kashrus & Program: Our program is Non-Gebrokts, under the strict supervision of Rabbi Nesanel Sommer. Separate swimming pools and beach access for men and women will be provided.',
  ];

  static EntertainmentItem _ent(String title, String text, String image) =>
      EntertainmentItem(title: title, summary: text, detail: text, image: image);

  static List<EntertainmentItem> get entertainment => [
    _ent(
      'Shulem Lemmer',
      'Experience an extraordinary evening with internationally acclaimed vocalist Shulem Lemmer, whose magnificent voice and remarkable vocal range have captivated audiences around the world.',
      GuettawayImages.entShulemLemmer,
    ),
    _ent(
      'Zusha',
      'Experience an electrifying night of soul-stirring music, infectious energy, and uplifting melodies.',
      GuettawayImages.entZusha,
    ),
    _ent(
      'Dovi Meisels',
      'Soulful vocals and heart-stirring kumzits by acclaimed Chassidic recording artist Dovi Meisels.',
      GuettawayImages.entDoviMeisels,
    ),
    _ent(
      'Yankeloo',
      'Yankeloo is a spirited Jewish singer known for engaging covers, live kumzitz sessions, and an energetic stage presence. He reimagines classics and mainstream hits like "Chicken in the Corn," "Sweet Home Alabama," and "Perfect."',
      GuettawayImages.entYankeloo,
    ),
    _ent(
      'Menachem Toker',
      'Program MC & Talent Show Host. Renowned Israeli radio and television personality, entertainer, and music producer. Known for his charismatic stage presence and engaging personality, Menachem will serve as our Program MC and host his famous Talent Show.',
      GuettawayImages.entMenachemToker,
    ),
    _ent(
      'Shimi Adar',
      'Motivational Entertainer. Dynamic motivational speaker and entertainer, Shimi Adar is the founder of Shimi2Jewmba and host of high-energy dance programs. With her infectious enthusiasm and personality, Shimi brings excitement, energy, and smiles to audiences of all ages.',
      GuettawayImages.entShimiAdar,
    ),
    _ent(
      'Nightlife',
      'Vibrant evening lounges, themed nights, hookah, and late-night celebrations.',
      ReserveImages.entertainmentNightlife,
    ),
    _ent(
      'Fireshows',
      'Spectacular oceanfront fire performances illuminating the Caribbean night.',
      ReserveImages.entertainmentFire,
    ),
  ];

  static List<KidsProgramItem> get kidsPrograms => [
    KidsProgramItem(
      title: 'Day Camp',
      summary:
      'The Guettaway Kids Club: age-appropriate programs for every child, from toddlers to teens.',
      detailTitle: 'Kids & Family Programs',
      detailSummary:
      'The Guettaway Kids Club: age-appropriate programs for every child, from toddlers to teens, with scheduling that syncs with the adult program.',
      // prothom image = list er thumbnail
      images: const [
        GuettawayImages.kidsProgram,
        GuettawayImages.kidsBallroomBlowups,
        GuettawayImages.kidsGiantSlide,
        GuettawayImages.kidsBouncyJumping,
        GuettawayImages.kidsInflatablePlayground,
        GuettawayImages.kidsToddlerBouncyCastle,
        GuettawayImages.kidsBounceObstacle,
        GuettawayImages.kidsSlideClimb,
      ],
      bodyTitle: 'Day Camp Program',
      body: const [
        TextBlock(
          heading: 'Kids Come First',
          text:
          '• Dedicated counselors for every age group\n• Child-friendly menus and 24/7 kid-approved snacks\n• On-site activities and entertainment',
        ),
        TextBlock(heading: 'Morning', text: 'Drop-off and age-specific programs.'),
        TextBlock(heading: 'Midday', text: 'Sports, pool time, and workshops.'),
        TextBlock(
          heading: 'Afternoon',
          text: 'Group activities, creative projects, or beach games.',
        ),
        TextBlock(
          heading: 'Evening',
          text: 'Family dinner, then teen lounges, live shows, or bonfires.',
        ),
        TextBlock(
          heading: 'Program Director — Rabbi Binyomin Schwartz',
          text:
          'With over 25 years of experience in children’s camps, Pesach programming, and children’s entertainment, Rabbi Schwartz focuses on age-appropriate scheduling, organization, child safety, and the social and emotional experience of each child.',
        ),
        TextBlock(
          heading: 'Toddlers & Young Children',
          text:
          'Gentle care, sensory play, music, and crafts in safe, welcoming spaces.',
        ),
        TextBlock(
          heading: 'Elementary Kids',
          text:
          'Daily activities including sports, pool games, scavenger hunts, and creative projects.',
        ),
        TextBlock(
          heading: 'Tweens',
          text:
          'Competitions, performances, off-site excursions, and programs built around independence and energy.',
        ),
        TextBlock(
          heading: 'Teens',
          text:
          'Separate programming for boys and girls, including sports, workshops, and Chol Hamoed outings. Teen programs are directed by the Teen Division staff and include exclusive classes led by presenters.',
        ),
        TextBlock(
          heading: 'Babysitting & Early Childcare',
          text:
          'Available for ages 0–2, with gentle care, sensory play, music, and crafts.\nAvailable for a fee.',
        ),
      ],
    ),
    KidsProgramItem(
      title: 'Babysitting',
      summary:
      'Babysitting & Early Childcare is available for ages 0–2, for a fee, with gentle care, sensory play, music, and crafts.',
      detailTitle: 'Babysitting',
      detailSummary:
      'Babysitting & Early Childcare is available for ages 0–2, for a fee, with gentle care, sensory play, music, and crafts.',
      images: const [ReserveImages.kidsBabysitting],
    ),
  ];

  static ScholarItem _sch(String name, String text, String image) =>
      ScholarItem(name: name, summary: text, detail: text, image: image);

  static List<ScholarItem> get scholars => [
    _sch(
      'Rabbi Eli Stefansky',
      'Founder of Mercaz Daf Yomi (MDY) | Internationally Renowned Educator & Inspirational Speaker.',
      GuettawayImages.schEliStefansky,
    ),
    _sch(
      'Rabbi Avi Wiesenfeld',
      'Renowned International Speaker, Author & Rosh Yeshiva (Yeshivas Beis Dovid in Jerusalem).',
      GuettawayImages.schAviWiesenfeld,
    ),
    _sch(
      'Shulem Lemmer',
      'Join us for an unforgettable Yom Tov as world-renowned Chazzan Shulem Lemmer graces us with his magnificent voice and inspiring tefillos throughout the entire Yom Tov.',
      GuettawayImages.schShulemLemmer,
    ),
    _sch(
      'Rabbi Meir Gavriel Elbaz',
      'Av Bet Din Badatz Meorot Ha\'Mishpat, Sephardic Director at Lander College for Men and head of the English division of Halacha Yomit.',
      GuettawayImages.schMeirElbaz,
    ),
  ];

  static AttractionItem _attr(
      String title, String text, String image, String mapQuery) =>
      AttractionItem(
        title: title,
        summary: text,
        detail: text,
        image: image,
        mapQuery: mapQuery,
      );

  static List<AttractionItem> get attractions => [
    _attr(
      'Xel-Ha Park',
      'Snorkel, float down the river and meet colorful parrots at this natural aquarium park on the Riviera Maya coast, by Xcaret.',
      GuettawayImages.attrXelHa,
      'Xel-Ha Park',
    ),
    _attr(
      'Rio Secreto',
      'Walk and swim through a spectacular underground river cave of stalactites and crystal-clear water near Playa del Carmen.',
      GuettawayImages.attrRioSecreto,
      'Rio Secreto Playa del Carmen',
    ),
    _attr(
      'Tulum Ruins',
      'Walk through an ancient Mayan walled city set on the cliffs above the Caribbean Sea.',
      GuettawayImages.attrTulumRuins,
      'Tulum Ruins',
    ),
    _attr(
      'Gran Cenote',
      'Swim in the crystal-clear freshwater of one of Tulum\'s most beautiful cenotes, a natural pool framed by rock and jungle.',
      GuettawayImages.attrGranCenote,
      'Gran Cenote Tulum',
    ),
    _attr(
      'Cenote Dos Ojos',
      'Explore the two connected cenotes of Dos Ojos, famous for turquoise water, cave formations and easy snorkeling.',
      GuettawayImages.attrDosOjos,
      'Cenote Dos Ojos',
    ),
    _attr(
      'Playa Paraiso',
      'Relax on the white sand and gentle turquoise waves of Playa Paraiso, one of the most beautiful beaches near Tulum.',
      GuettawayImages.attrPlayaParaiso,
      'Playa Paraiso Tulum',
    ),
    _attr(
      'Coba Ruins',
      'Explore the jungle-covered Mayan city of Coba and climb Nohoch Mul, one of the tallest pyramids on the Yucatan Peninsula.',
      GuettawayImages.attrCoba,
      'Coba Ruins',
    ),
    _attr(
      'Ek Balam',
      'Visit the ancient Mayan city of Ek Balam, where you can climb the great Acropolis for views over the surrounding jungle.',
      GuettawayImages.attrEkBalam,
      'Ek Balam',
    ),
    _attr(
      'Valladolid',
      'Stroll the colorful colonial streets of Valladolid, a charming Yucatan town with a historic convent and local markets.',
      GuettawayImages.attrValladolid,
      'Valladolid Yucatan',
    ),
    _attr(
      'Yal-Ku Lagoon',
      'Snorkel among colorful fish in the calm, turquoise waters of this natural lagoon near Akumal, ringed by mangroves.',
      GuettawayImages.attrYalKu,
      'Yal-Ku Lagoon Akumal',
    ),
  ];
}
