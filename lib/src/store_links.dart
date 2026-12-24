/// Links to an app's store page. The "rate" option opens the store page
/// instead of calling the in-app review API, because Google's in-app review
/// guidelines forbid asking a question before the review card.
abstract final class StoreLinks {
  /// Google Play listing, opened in the Play Store app.
  static Uri playListing(String packageName) =>
      Uri.parse('market://details?id=${Uri.encodeQueryComponent(packageName)}');

  /// Google Play listing on the web, for when the Play Store app is missing.
  static Uri playListingWeb(String packageName) =>
      Uri.https('play.google.com', '/store/apps/details', {'id': packageName});

  /// App Store page with the review sheet open.
  static Uri appStoreReview(String appStoreId) {
    if (!RegExp(r'^\d+$').hasMatch(appStoreId)) {
      throw ArgumentError.value(appStoreId, 'appStoreId', 'Digits only');
    }
    return Uri.parse(
      'https://apps.apple.com/app/id$appStoreId?action=write-review',
    );
  }
}
