import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:nonogram/core/context_ext.dart';
import 'package:nonogram/core/toast_utils.dart';
import 'package:nonogram/data/custom_levels/custom_level_repository.dart';
import 'package:provider/provider.dart';

import 'receive_level_handler.dart';

/// Scans a level QR code with the camera, or from an image in the photos.
class ScanLevelScreen extends StatefulWidget {
  const ScanLevelScreen({super.key});

  @override
  State<ScanLevelScreen> createState() => _ScanLevelScreenState();
}

class _ScanLevelScreenState extends State<ScanLevelScreen> {
  final _scanner = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
    formats: const [BarcodeFormat.qrCode],
  );

  /// One code at a time: the camera keeps reporting while a code is read.
  bool _busy = false;

  @override
  void dispose() {
    _scanner.dispose();
    super.dispose();
  }

  Future<void> _handle(String? code) async {
    if (_busy || code == null || code.isEmpty) return;
    _busy = true;
    await receiveLevelCode(
      context,
      context.read<CustomLevelRepository>(),
      code,
    );
    _busy = false;
  }

  void _onDetect(BarcodeCapture capture) {
    final codes = capture.barcodes.map((b) => b.rawValue).nonNulls;
    if (codes.isNotEmpty) _handle(codes.first);
  }

  Future<void> _pickImage() async {
    final l10n = context.l10n;
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image == null || !mounted) return;
    final capture = await _scanner.analyzeImage(
      image.path,
      formats: const [BarcodeFormat.qrCode],
    );
    final code = capture?.barcodes
        .map((b) => b.rawValue)
        .firstWhere((v) => v != null, orElse: () => null);
    if (code == null) return ToastUtils.warning(title: l10n.createScanNoCode);
    if (mounted) await _handle(code);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text(l10n.createScanTitle),
        actions: [
          IconButton(
            tooltip: l10n.createFlash,
            onPressed: _scanner.toggleTorch,
            icon: const Icon(LucideIcons.zap),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                MobileScanner(
                  controller: _scanner,
                  onDetect: _onDetect,
                  errorBuilder: (context, _) =>
                      _CameraUnavailable(text: l10n.createScanNoCamera),
                ),
                const IgnorePointer(child: _Viewfinder()),
                Positioned(
                  left: 32,
                  right: 32,
                  bottom: 24,
                  child: Text(
                    l10n.createScanHint,
                    textAlign: TextAlign.center,
                    style: context.bodyMedium.copyWith(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
          _pickButton(context),
        ],
      ),
    );
  }

  Widget _pickButton(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: OutlinedButton.icon(
          key: const ValueKey('scan-pick-image'),
          onPressed: _pickImage,
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(52),
            foregroundColor: Colors.white,
            side: const BorderSide(color: Colors.white54),
          ),
          icon: const Icon(LucideIcons.image, size: 20),
          label: Text(l10n.createPickImage),
        ),
      ),
    );
  }
}

/// Square frame showing where to hold the code.
class _Viewfinder extends StatelessWidget {
  const _Viewfinder();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 250,
        height: 250,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white, width: 3),
          borderRadius: BorderRadius.circular(24),
        ),
      ),
    );
  }
}

class _CameraUnavailable extends StatelessWidget {
  const _CameraUnavailable({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: const Color(0xFF151922),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                LucideIcons.cameraOff,
                color: Colors.white70,
                size: 40,
              ),
              const SizedBox(height: 12),
              Text(
                text,
                textAlign: TextAlign.center,
                style: context.bodyMedium.copyWith(color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
