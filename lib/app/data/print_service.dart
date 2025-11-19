import 'dart:typed_data';
import 'package:blue_thermal_printer/blue_thermal_printer.dart';
import 'package:esc_pos_utils_plus/esc_pos_utils_plus.dart';

class PrintService {
  BlueThermalPrinter bluetooth = BlueThermalPrinter.instance;

  Future<List<BluetoothDevice>> scanDevices() async {
    return await bluetooth.getBondedDevices();
  }

  Future<bool> connect(BluetoothDevice device) async {
    try {
      await bluetooth.connect(device);
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> printQr(String data) async {
    final profile = await CapabilityProfile.load();
    final generator = Generator(PaperSize.mm58, profile);

    List<int> bytes = [];

    bytes += generator.text(
      'QR CODE',
      styles: const PosStyles(align: PosAlign.center, bold: true),
    );
    bytes += generator.qrcode(data, size: QRSize.size6);
    bytes += generator.feed(2);

    bluetooth.writeBytes(Uint8List.fromList(bytes));
  }
}
