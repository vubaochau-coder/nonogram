import 'package:flutter/material.dart';
import 'package:nonogram/ads/ad_config.dart';
import 'package:nonogram/ads/ad_service.dart';
import 'package:provider/provider.dart';

import '../tester_settings.dart';
import '../widgets/tester_frame.dart';

/// Ad consent (GDPR): simulate a user in the EEA to check the consent form
/// and the "Ad privacy" button that the privacy policy promises.
class TesterConsentSection extends StatefulWidget {
  const TesterConsentSection({super.key, required this.ads});

  final AdService ads;

  @override
  State<TesterConsentSection> createState() => _TesterConsentSectionState();
}

class _TesterConsentSectionState extends State<TesterConsentSection> {
  bool _busy = false;
  List<String> _report = const [];

  @override
  void initState() {
    super.initState();
    _refreshReport();
  }

  Future<void> _refreshReport() async {
    final report = await widget.ads.debugConsentReport();
    if (mounted) setState(() => _report = report);
  }

  Future<void> _run(Future<void> Function() action, String done) async {
    setState(() => _busy = true);
    try {
      await action();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
    await _refreshReport();
    if (mounted) testerToast(context, done);
  }

  Future<void> _setEea(bool value) {
    final tester = context.read<TesterSettings>();
    return _run(() async {
      await tester.setConsentDebugEea(value);
      // The consent SDK caches the geography: forget it and ask again.
      await widget.ads.debugResetConsent();
    }, value ? 'Đang giả lập EEA' : 'Đã tắt giả lập EEA');
  }

  @override
  Widget build(BuildContext context) {
    final tester = context.watch<TesterSettings>();
    final ads = widget.ads;
    return ValueListenableBuilder<bool>(
      valueListenable: ads.privacyOptionsRequired,
      builder: (context, required, _) => TesterSection(
        title: 'Đồng ý quảng cáo (GDPR)',
        children: [
          SwitchListTile(
            key: const ValueKey('tester-consent-eea'),
            contentPadding: EdgeInsets.zero,
            title: const Text('Giả lập người dùng ở EEA'),
            subtitle: const Text(
              'Bật là xoá lựa chọn đã lưu và hỏi lại như người dùng ở châu '
              'Âu: hiện hộp thoại đồng ý và nút "Quyền riêng tư quảng cáo".',
            ),
            value: tester.consentDebugEea,
            onChanged: _busy ? null : _setEea,
          ),
          TesterInfo(
            'Nút "Quyền riêng tư quảng cáo"',
            required ? 'đang hiện' : 'ẩn (không cần)',
          ),
          TesterInfo(
            'Máy thử nghiệm đã khai báo',
            '${AdTestDevices.ids.length} máy',
          ),
          if (_report.isNotEmpty) _ReportBox(_report),
          const SizedBox(height: 8),
          TesterButtons([
            TesterBtn(
              'Xoá lựa chọn & hỏi lại',
              _busy
                  ? null
                  : () => _run(ads.debugResetConsent, 'Đã xoá lựa chọn đồng ý'),
            ),
            TesterBtn(
              'Mở "Quyền riêng tư quảng cáo"',
              _busy || !required
                  ? null
                  : () => _run(ads.showPrivacyOptions, 'Đã đóng hộp thoại'),
            ),
          ]),
          const TesterNote(
            'Chỉ có tác dụng trên máy ảo và máy có trong AdTestDevices.ids '
            '(lib/ads/ad_config.dart). Thêm máy: chạy app bản dev, tìm '
            '"addTestDeviceHashedId" trong logcat rồi chép mã vào danh sách. '
            'Nút thật nằm ở tab Tôi → Thêm và hộp Cài đặt trong màn chơi. '
            'Khung xám là trạng thái của SDK đồng ý (UMP), chụp gửi khi báo '
            'lỗi.',
          ),
        ],
      ),
    );
  }
}

/// Raw consent SDK state, so a missing consent form can be explained.
class _ReportBox extends StatelessWidget {
  const _ReportBox(this.lines);

  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      key: const ValueKey('tester-consent-report'),
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(8),
      ),
      child: SelectableText(
        lines.join('\n'),
        style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
      ),
    );
  }
}
