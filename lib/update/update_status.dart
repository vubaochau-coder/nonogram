/// What Google Play reports about a newer version of the app.
enum UpdateStatus {
  /// No newer version, or not installed from Google Play.
  none,

  /// A newer version can be downloaded.
  available,

  /// A newer version was downloaded and waits to be installed.
  downloaded,
}
