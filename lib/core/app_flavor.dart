import 'package:flutter/foundation.dart' show kReleaseMode;
import 'package:flutter/services.dart' show appFlavor;

/// Whether the tester tools are compiled into this build at all.
///
/// A compile-time constant: a release build without
/// `--dart-define=FLAVOR=dev` (the store build) gets `false`, so the
/// compiler drops every tester screen and helper guarded by it. Debug,
/// profile and test builds keep them. Forgetting the define therefore only
/// removes the tools from a dev build; it never ships them in a store build.
const bool kTesterToolsCompiled =
    !kReleaseMode || String.fromEnvironment('FLAVOR') == 'dev';

/// Bản build của app, chọn bằng `--flavor` khi build (bản `dev` release còn
/// cần `--dart-define=FLAVOR=dev`, xem [kTesterToolsCompiled]).
///
/// - [dev]: bản thử nội bộ (Distribute lên Firebase App Distribution). Có công
///   cụ tester và dùng ID quảng cáo thử nghiệm.
/// - [store]: bản phát hành lên store. Không có công cụ tester, dùng ID quảng
///   cáo thật.
///
/// Build không truyền `--flavor` (iOS, web, `flutter test`) được coi là
/// [store].
enum AppFlavor {
  dev,
  store;

  static AppFlavor get current => fromName(appFlavor);

  static AppFlavor fromName(String? name) => name == 'dev' ? dev : store;

  /// Công cụ tester (tua giờ, cửa hàng giả, giải ngay...) trong tab "Tôi".
  bool get hasTesterTools => kTesterToolsCompiled && this == dev;
}
