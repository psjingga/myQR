import 'package:get/get.dart';
import 'package:blue_thermal_printer/blue_thermal_printer.dart';

import '../../../data/print_service.dart';

class HomeController extends GetxController {
  var text = "Hello QR!".obs;
  var qrSize = 200.0.obs;

  PrintService printer = PrintService();

  var devices = <BluetoothDevice>[].obs;
  var connectedDevice = Rxn<BluetoothDevice>();

  void scanPrinters() async {
    devices.value = await printer.scanDevices();
  }

  void connectPrinter(BluetoothDevice device) async {
    bool ok = await printer.connect(device);
    if (ok) {
      connectedDevice.value = device;
      Get.snackbar("Printer", "Berhasil terhubung ke ${device.name}");
    } else {
      Get.snackbar("Gagal", "Tidak bisa connect printer");
    }
  }

  void printQr() {
    if (connectedDevice.value == null) {
      Get.snackbar("Printer", "Belum memilih printer");
      return;
    }
    printer.printQr(text.value);
  }
}
