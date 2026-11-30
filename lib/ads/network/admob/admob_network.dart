import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../../ad_config.dart';
import '../../ad_events.dart';
import '../../ad_placement.dart';
import '../ad_network.dart';
import 'admob_slot.dart';

/// Google AdMob. Bật đấu giá (bidding) với các mạng khác chỉ cần cấu hình
/// trên web AdMob và thêm package adapter tương ứng (`gma_mediation_*`), không
/// phải sửa lớp này.
class AdMobNetwork implements AdNetwork {
  /// [debugEea] (tester tools only): report this device as being in the EEA
  /// to the consent SDK, on emulators and [AdTestDevices.ids].
  AdMobNetwork({bool Function()? debugEea})
    : consent = _UmpConsentGate(debugEea);

  @override
  final ConsentGate consent;

  @override
  Future<void> initialize() async {
    // Đặt trước khi khởi động SDK để cả lượt tải đầu tiên đã là quảng cáo mẫu
    // trên máy thử nghiệm.
    await MobileAds.instance.updateRequestConfiguration(
      RequestConfiguration(testDeviceIds: AdTestDevices.ids),
    );
    await MobileAds.instance.initialize();
  }

  @override
  FullScreenAdSlot createSlot({
    required AdFormat format,
    required String unitId,
    required AdEventSink events,
  }) => switch (format) {
    AdFormat.rewarded => AdMobRewardedSlot(unitId: unitId, events: events),
    AdFormat.interstitial => AdMobInterstitialSlot(
      unitId: unitId,
      events: events,
    ),
  };
}

/// Google User Messaging Platform: hỏi ý kiến theo GDPR (chỉ ở vùng bắt
/// buộc). Lỗi mạng thì bỏ qua, lần mở app sau sẽ hỏi lại.
class _UmpConsentGate implements ConsentGate {
  _UmpConsentGate(this._debugEea);

  final bool Function()? _debugEea;
  String? _lastError;

  ConsentRequestParameters _parameters() {
    if (_debugEea?.call() != true) return ConsentRequestParameters();
    return ConsentRequestParameters(
      consentDebugSettings: ConsentDebugSettings(
        debugGeography: DebugGeography.debugGeographyEea,
        testIdentifiers: AdTestDevices.ids,
      ),
    );
  }

  @override
  Future<void> gather() {
    final done = Completer<void>();
    void finish() {
      if (!done.isCompleted) done.complete();
    }

    _lastError = null;
    ConsentInformation.instance.requestConsentInfoUpdate(
      _parameters(),
      () => ConsentForm.loadAndShowConsentFormIfRequired((error) {
        if (error != null) _fail('Consent form', error);
        finish();
      }),
      (error) {
        _fail('Consent info update', error);
        finish();
      },
    );
    return done.future;
  }

  @override
  Future<bool> canRequestAds() => ConsentInformation.instance.canRequestAds();

  @override
  Future<bool> privacyOptionsRequired() async =>
      await ConsentInformation.instance.getPrivacyOptionsRequirementStatus() ==
      PrivacyOptionsRequirementStatus.required;

  @override
  Future<void> showPrivacyOptions() {
    final done = Completer<void>();
    ConsentForm.showPrivacyOptionsForm((error) {
      if (error != null) _fail('Privacy options', error);
      if (!done.isCompleted) done.complete();
    });
    return done.future;
  }

  @override
  Future<void> reset() => ConsentInformation.instance.reset();

  void _fail(String step, FormError error) {
    _lastError = '$step: ${error.errorCode} ${error.message}';
    debugPrint(_lastError);
  }

  @override
  Future<List<String>> debugReport() async {
    final info = ConsentInformation.instance;
    return [
      'EEA debug: ${_debugEea?.call() == true ? 'on' : 'off'}',
      'Consent status: ${(await info.getConsentStatus()).name}',
      'Form available: ${await info.isConsentFormAvailable()}',
      'Privacy options: ${(await info.getPrivacyOptionsRequirementStatus()).name}',
      'Can request ads: ${await info.canRequestAds()}',
      'Last error: ${_lastError ?? 'none'}',
    ];
  }
}
