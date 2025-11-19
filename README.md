# 📱 QR Code Generator App (Flutter + GetX)

Aplikasi Flutter untuk membuat dan mengcustom QR Code dengan warna,
border, dan logo di tengah. Mendukung **Bluetooth Thermal Printer**
untuk mencetak QR code langsung dari aplikasi.

## 🚀 Fitur Utama

-   ✔️ Generate QR Code dari teks atau URL\
-   ✔️ Custom warna QR\
-   ✔️ Custom warna background\
-   ✔️ Border QR\
-   ✔️ Menambahkan logo di tengah QR\
-   ✔️ Menyimpan QR sebagai gambar\
-   ✔️ Mencetak QR menggunakan **Bluetooth Thermal Printer**\
-   ✔️ State management menggunakan **GetX**\
-   ✔️ UI modern dan minimalis

## 📦 Tech Stack

-   Flutter (3.x)\
-   GetX\
-   qr_flutter\
-   blue_thermal_printer\
-   google_fonts\
-   image_picker

## 📁 Struktur Folder

    lib/
     ├── app/
     │   ├── modules/
     │   │   └── home/
     │   │        ├── controllers/
     │   │        │     └── home_controller.dart
     │   │        ├── views/
     │   │        │     └── home_view.dart
     │   │        └── widgets/
     │   │              └── qr_preview.dart
     │   └── routes/
     │         └── app_pages.dart
     └── main.dart

## 🔧 Instalasi & Setup

### 1️⃣ Clone repo

``` bash
git clone https://github.com/username/qr_generator.git
cd qr_generator
```

### 2️⃣ Install dependencies

``` bash
flutter pub get
```

### 3️⃣ Jalankan aplikasi

``` bash
flutter run
```

## 📸 Tampilan UI

Tambahkan screenshot sesuai kebutuhan.

## 🧩 Contoh Code QR

``` dart
QrImage(
  data: controller.text.value,
  version: QrVersions.auto,
  size: 220,
  foregroundColor: controller.qrColor.value,
  embeddedImage: controller.logoImage.value,
  embeddedImageStyle: QrEmbeddedImageStyle(
    size: Size(50, 50),
  ),
);
```

## 🖨️ Print Bluetooth Thermal

``` dart
bluetooth.printImage(pathQrImage);
bluetooth.printNewLine();
bluetooth.paperCut();
```

## 📜 Lisensi

MIT License © 2025
