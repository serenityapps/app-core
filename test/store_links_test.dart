import 'package:flutter_test/flutter_test.dart';
import 'package:serenity_core/serenity_core.dart';

void main() {
  test('play links', () {
    expect(
      StoreLinks.playListing('org.serenityapps.units').toString(),
      'market://details?id=org.serenityapps.units',
    );
    expect(
      StoreLinks.playListingWeb('org.serenityapps.units').toString(),
      'https://play.google.com/store/apps/details?id=org.serenityapps.units',
    );
  });

  test('app store review link', () {
    expect(
      StoreLinks.appStoreReview('123456789').toString(),
      'https://apps.apple.com/app/id123456789?action=write-review',
    );
    expect(() => StoreLinks.appStoreReview('12a'), throwsArgumentError);
  });
}
