/// Store / website links used by the Profile pages (Rate Us, Share this App).
///
/// TODO: app store e publish hole real ID gulo boshate hobe.
///  - [appStoreId]: App Store Connect er numeric Apple ID (e.g. '1234567890')
///  - [androidPackage]: android/app/build.gradle er applicationId
class AppLinks {
  AppLinks._();

  static const String appName = 'Diamond Club Vacations';
  static const String website = 'https://dcvacations.com';

  static const String appStoreId = ''; // TODO: real App Store ID
  static const String androidPackage = 'com.example.diamond_club'; // TODO

  static String get appStoreUrl => appStoreId.isEmpty
      ? website
      : 'https://apps.apple.com/app/id$appStoreId';

  /// Opens the App Store directly on the "Write a Review" sheet.
  static String get appStoreReviewUrl => appStoreId.isEmpty
      ? website
      : 'https://apps.apple.com/app/id$appStoreId?action=write-review';

  static String get playStoreUrl =>
      'https://play.google.com/store/apps/details?id=$androidPackage';
}
