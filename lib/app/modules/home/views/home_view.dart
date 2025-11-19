import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import 'package:qr_flutter/qr_flutter.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text("QR Generator"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Masukkan Teks",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),

            Obx(() => TextField(
                  onChanged: (v) => controller.text.value = v,
                  controller:
                      TextEditingController(text: controller.text.value),
                  decoration: InputDecoration(
                    hintText: "Tulis teks di sini...",
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                )),
            const SizedBox(height: 20),

            Center(
              child: Obx(() => QrImageView(
                    data: controller.text.value,
                    size: controller.qrSize.value,
                  )),
            ),

            const SizedBox(height: 20),

            const Text("Ukuran QR"),
            Obx(() => Slider(
                  value: controller.qrSize.value,
                  min: 100,
                  max: 400,
                  onChanged: (v) => controller.qrSize.value = v,
                )),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.print),
                    label: const Text("Print QR"),
                    onPressed: () => controller.printQr(),
                  ),
                )
              ],
            ),

            const SizedBox(height: 20),
            const Text("Pilih Printer",
                style: TextStyle(fontWeight: FontWeight.bold)),

            ElevatedButton.icon(
              icon: const Icon(Icons.bluetooth_searching),
              label: const Text("Scan Printer"),
              onPressed: () => controller.scanPrinters(),
            ),

            Obx(() => Expanded(
                  child: ListView(
                    children: controller.devices
                        .map((d) => ListTile(
                              title: Text(d.name ?? "Unknown"),
                              subtitle: Text(d.address ?? ""),
                              trailing: ElevatedButton(
                                onPressed: () =>
                                    controller.connectPrinter(d),
                                child: const Text("Connect"),
                              ),
                            ))
                        .toList(),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
