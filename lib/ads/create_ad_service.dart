import 'package:flutter/foundation.dart';

import '../core/app_flavor.dart';
import '../premium/premium_controller.dart';
import '../tester/tester_settings.dart';
import 'ad_config.dart';
import 'ad_entitlements.dart';
import 'ad_manager.dart';
import 'ad_service.dart';
import 'interstitial_policy.dart';
import 'network/admob/admob_network.dart';

/// Quảng cáo AdMob chỉ có trên Android (chưa cấu hình cho iOS). Bản `store`
/// dùng ID thật, bản `dev` dùng ID thử nghiệm (xem [AdConfig.forFlavor]).
/// Mua gói không quảng cáo ([premium]) thì tắt quảng cáo xen kẽ.
/// Công cụ tester ([tester]): bỏ giãn cách quảng cáo xen kẽ, giả lập EEA.
AdService createAdService(
  AppFlavor flavor,
  PremiumController? premium, {
  TesterSettings? tester,
}) {
  final android = !kIsWeb && defaultTargetPlatform == TargetPlatform.android;
  if (!android) return NoAdService();
  final config = AdConfig.forFlavor(flavor);
  return AdManager(
    network: AdMobNetwork(
      debugEea: !kTesterToolsCompiled || tester == null
          ? null
          : () => tester.consentDebugEea,
    ),
    config: config,
    entitlements: premium ?? const NoAdEntitlements(),
    policy: InterstitialPolicy(
      config: config.interstitial,
      ignoreInterval: !kTesterToolsCompiled || tester == null
          ? null
          : () => tester.adsNoInterval,
    ),
  );
}
