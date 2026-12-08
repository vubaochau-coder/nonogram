import 'package:url_launcher/url_launcher.dart';

/// Opens a link outside the app (the store, a browser); replaced in tests
/// through a `Provider<LinkOpener>`. Returns whether something opened it.
typedef LinkOpener = Future<bool> Function(Uri uri);

/// The real opener: the app that handles [uri] (Google Play for store
/// links), else the browser.
Future<bool> openExternalLink(Uri uri) =>
    launchUrl(uri, mode: LaunchMode.externalApplication);

/// The developer's page on Google Play: every Pixel game, so new games need
/// no app update.
final moreGamesUri = Uri.parse(
  'https://play.google.com/store/apps/dev?id=5625120189505211330',
);

/// This game's page on Google Play, where the player can rate it.
final storeListingUri = Uri.parse(
  'https://play.google.com/store/apps/details?id=com.chauvb.nonogram',
);
