import 'update_status.dart';

/// The store side of in-app updates; replaced in tests.
abstract interface class UpdateGateway {
  /// Asks the store whether a newer version exists.
  Future<UpdateStatus> check();

  /// Shows the store's update card and downloads in the background while
  /// the player keeps playing. True once the download finished, false when
  /// the player closed the card.
  Future<bool> download();

  /// Installs a downloaded update; the app restarts, so the returned future
  /// may never complete.
  Future<void> install();
}
