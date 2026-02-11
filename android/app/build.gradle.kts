plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.test_version"
    compileSdk = flutter.compileSdkVersion // NOTE: Flutter (3.38) (16 KB page size) (API 36+)
    ndkVersion = flutter.ndkVersion // NOTE: Flutter (3.38) (16 KB page size) min r28

    compileOptions {
        // NOTE: Flutter (3.38) (16 KB page size) min 17 untuk flutter 3.38
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        // NOTE: Flutter (3.38) (16 KB page size) min 17 untuk flutter 3.38
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.example.test_version"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion // NOTE: Flutter (3.38) (16 KB page size) (API 24+)
        targetSdk = flutter.targetSdkVersion // NOTE: Flutter (3.38) (16 KB page size) (API 36)
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
