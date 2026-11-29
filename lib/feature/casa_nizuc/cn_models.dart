import 'package:flutter/foundation.dart';

/// Casa Nizuc section er (web: /casa-nizuc/...) page gulo block diye toiri.
/// Protita page = hero + block er list. Block gulo CnBlockView render kore.
class CnPageModel {
  const CnPageModel({
    required this.title,
    required this.subtitle,
    required this.heroImage,
    required this.blocks,
    this.showNav = false,
  });

  final String title;
  final String subtitle;
  final String heroImage;
  final List<CnBlock> blocks;

  /// Hub page e upore section nav (About, Overview, ...) dekhabe
  final bool showNav;
}

sealed class CnBlock {
  const CnBlock();
}

/// Section heading: choto eyebrow, boro serif title, paragraph
class CnSection extends CnBlock {
  const CnSection({this.eyebrow, this.title, this.paragraphs = const []});
  final String? eyebrow;
  final String? title;
  final List<String> paragraphs;
}

/// Image card: upore photo, niche title / body / action
class CnCard extends CnBlock {
  const CnCard({
    required this.image,
    required this.title,
    this.eyebrow,
    this.subtitle,
    this.body,
    this.badge,
    this.actionLabel,
    this.onTap,
  });
  final String image;
  final String title;
  final String? eyebrow;
  final String? subtitle;
  final String? body;
  final String? badge;
  final String? actionLabel;
  final VoidCallback? onTap;
}

class CnPrice {
  const CnPrice(this.label, this.amount, this.unit, {this.note});
  final String label;
  final String amount;
  final String unit;
  final String? note;
}

/// Price box (GKDE, Shabbat package)
class CnPrices extends CnBlock {
  const CnPrices({required this.rows, this.title, this.note});
  final String? title;
  final List<CnPrice> rows;
  final String? note;
}

class CnStep {
  const CnStep(this.label, this.title, this.body);
  final String label;
  final String title;
  final String body;
}

/// Numbered timeline (Shabbat er Friday -> Motzei Shabbat, GKDE er din)
class CnSteps extends CnBlock {
  const CnSteps(this.items);
  final List<CnStep> items;
}

class CnFeature {
  const CnFeature(this.title, this.body, {this.tag});
  final String title;
  final String body;
  final String? tag;
}

/// Title + body er list (Shabbat-ready features, Good to know, ...)
class CnFeatures extends CnBlock {
  const CnFeatures(this.items);
  final List<CnFeature> items;
}

class CnBullets extends CnBlock {
  const CnBullets(this.items, {this.title});
  final String? title;
  final List<String> items;
}

class CnChips extends CnBlock {
  const CnChips(this.items);
  final List<String> items;
}

/// Label -> value (GKDE "The details")
class CnFacts extends CnBlock {
  const CnFacts(this.pairs);
  final List<(String, String)> pairs;
}

class CnQuote extends CnBlock {
  const CnQuote(this.text);
  final String text;
}

class CnButton extends CnBlock {
  const CnButton(this.label, this.onTap, {this.outlined = false});
  final String label;
  final VoidCallback onTap;
  final bool outlined;
}

class CnImage extends CnBlock {
  const CnImage(this.image);
  final String image;
}

class CnGallery extends CnBlock {
  const CnGallery(this.images);
  final List<String> images;
}

class CnHoliday {
  const CnHoliday(this.title, this.date, this.image, this.category);
  final String title;
  final String date;
  final String image;
  final String category;
}

/// Calendar of Events: filter (All / Jewish / American / School Breaks) + grid
class CnHolidays extends CnBlock {
  const CnHolidays(this.items);
  final List<CnHoliday> items;
}

/// Events page er "Request a Proposal" form
class CnProposalForm extends CnBlock {
  const CnProposalForm();
}
