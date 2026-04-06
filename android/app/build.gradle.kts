plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
    // This plugin reads your google-services.json file
    id("com.google.gms.google-services")
}

android {
    // This must match the package name in your Firebase Console and google-services.json
    namespace = "com.example.quiz"
    compileSdk = 34
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        applicationId = "com.example.quiz"

        // Firebase requires minSdk 21, but 23 is recommended for better compatibility
        minSdk = flutter.minSdkVersion

        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName

        // Helps avoid 'Dex' errors as you add more Firebase libraries
        multiDexEnabled = true
    }

    buildTypes {
        release {
            // Signing with the debug keys for now so 'flutter run --release' works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    // Import the Firebase BoM to manage library versions automatically
    implementation(platform("com.google.firebase:firebase-bom:33.1.0"))
    implementation("com.google.firebase:firebase-analytics")
}
