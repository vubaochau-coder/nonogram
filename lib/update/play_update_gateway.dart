import 'package:in_app_update/in_app_update.dart';

import 'update_gateway.dart';
import 'update_status.dart';

/// Google Play In-App Updates, flexible flow: Play draws the "Update
/// available" card itself. Works only in builds installed from Google Play.
final class PlayUpdateGateway implements UpdateGateway {
  const PlayUpdateGateway();

  @override
  Future<UpdateStatus> check() async {
    final info = await InAppUpdate.checkForUpdate();
    if (info.installStatus == InstallStatus.downloaded) {
      return UpdateStatus.downloaded;
    }
    final available =
        info.updateAvailability == UpdateAvailability.updateAvailable &&
        info.flexibleUpdateAllowed;
    return available ? UpdateStatus.available : UpdateStatus.none;
  }

  @override
  Future<bool> download() async =>
      await InAppUpdate.startFlexibleUpdate() == AppUpdateResult.success;

  @override
  Future<void> install() => InAppUpdate.completeFlexibleUpdate();
}
