import 'package:flutter/material.dart';
import 'package:nonogram/core/context_ext.dart';
import 'package:qr_flutter/qr_flutter.dart';

import 'level_qr.dart';

/// The QR code of a level with the app logo in its center, the level name
/// and its details. Always black on white, also in dark mode, so the code
/// scans well and the saved image looks the same everywhere.
class LevelQrCardWidget extends StatelessWidget {
  const LevelQrCardWidget({
    super.key,
    required this.code,
    required this.title,
    required this.meta,
  });

  final String code;
  final String title;
  final String meta;

  /// The logo covers at most this share of the QR side; level H error
  /// correction restores the modules under it.
  static const logoRatio = 0.2;

  static const _ink = Color(0xFF1B1F2A);

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFE3E6EE)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
        child: Column(
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final side = constraints.maxWidth.clamp(0.0, 300.0);
                return SizedBox.square(dimension: side, child: _qr(side));
              },
            ),
            const SizedBox(height: 14),
            Text(
              title,
              textAlign: TextAlign.center,
              style: context.titleLarge.copyWith(color: _ink),
            ),
            const SizedBox(height: 2),
            Text(
              meta,
              textAlign: TextAlign.center,
              style: context.bodyMedium.copyWith(
                color: const Color(0xFF5B6274),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _qr(double side) {
    final logo = side * logoRatio;
    return Stack(
      alignment: Alignment.center,
      children: [
        QrImageView.withQr(
          qr: levelQrCode(code),
          size: side,
          padding: EdgeInsets.zero,
          backgroundColor: Colors.white,
          eyeStyle: const QrEyeStyle(eyeShape: QrEyeShape.square, color: _ink),
          dataModuleStyle: const QrDataModuleStyle(
            dataModuleShape: QrDataModuleShape.square,
            color: _ink,
          ),
        ),
        Container(
          width: logo,
          height: logo,
          padding: EdgeInsets.all(logo * 0.06),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(logo * 0.26),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(logo * 0.2),
            child: Image.asset('assets/branding/logo.png'),
          ),
        ),
      ],
    );
  }
}
