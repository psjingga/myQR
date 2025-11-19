import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../controllers/scan_controller.dart';

class ScanView extends GetView<ScanController> {
  const ScanView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Scan QR"),
      ),
      body: Stack(
        children: [
          MobileScanner(
            onDetect: (capture) {
              final barcode = capture.barcodes.first;
              controller.result.value = barcode.rawValue ?? "";
            },
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Obx(() => Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.white70,
                  child: Text(
                    controller.result.value.isEmpty
                        ? "Scan sesuatu..."
                        : controller.result.value,
                    style: const TextStyle(fontSize: 16),
                  ),
                )),
          )
        ],
      ),
    );
  }
}
