import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../l10n/app_localizations.dart';

/// Pantalla full-screen para escanear un código de barras EAN con la cámara.
/// Al detectar un código válido (8–14 dígitos), hace pop con el valor.
class EanScannerScreen extends StatefulWidget {
  const EanScannerScreen({super.key});

  @override
  State<EanScannerScreen> createState() => _EanScannerScreenState();
}

class _EanScannerScreenState extends State<EanScannerScreen> {
  late final MobileScannerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = MobileScannerController(
      detectionSpeed: DetectionSpeed.normal,
      facing: CameraFacing.back,
      formats: kIsWeb ? const <BarcodeFormat>[] : [BarcodeFormat.ean8, BarcodeFormat.ean13],
    );
  }

  bool _alreadyPopped = false;

  void _onDetect(BarcodeCapture capture) {
    if (_alreadyPopped) return;
    final list = capture.barcodes;
    if (list.isEmpty) return;
    final barcode = list.first;
    final raw = barcode.rawValue;
    if (raw == null || raw.isEmpty) return;
    final digits = raw.replaceAll(RegExp(r'\D'), '');
    if (digits.length >= 8 && digits.length <= 14) {
      _alreadyPopped = true;
      Navigator.of(context).pop(digits);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(l10n.scanEanTitle),
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
        actions: kIsWeb
            ? null
            : [
                IconButton(
                  icon: ValueListenableBuilder<MobileScannerState>(
                    valueListenable: _controller,
                    builder: (_, state, __) {
                      switch (state.torchState) {
                        case TorchState.off:
                          return const Icon(Icons.flash_off_rounded);
                        case TorchState.on:
                          return const Icon(Icons.flash_on_rounded);
                        default:
                          return const Icon(Icons.flash_off_rounded);
                      }
                    },
                  ),
                  onPressed: () => _controller.toggleTorch(),
                ),
              ],
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          MobileScanner(
            controller: _controller,
            onDetect: _onDetect,
            errorBuilder: (context, error, child) =>
                Center(child: Text('${l10n.errorLoading}: $error')),
          ),
          SafeArea(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  l10n.scanEanHint,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
