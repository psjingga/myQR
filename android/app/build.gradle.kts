plugins {
    id("com.android.application")
    id("kotlin-android")
    // Flutter plugin must be applied after Android & Kotlin
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.qr_code"

    // gunakan versi dari Flutter (compileSdk, minSdk, targetSdk)
    compileSdk = flutter.compileSdkVersion

    // ❗ Penting: HAPUS ndkVersion karena project tidak butuh NDK
    // ndkVersion = flutter.ndkVersion  <-- dihapus

    defaultConfig {
        applicationId = "com.example.qr_code"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    buildTypes {
        release {
            // sementara pakai debug keystore biar build lancar
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
