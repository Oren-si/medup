@Suppress("UnstableApiUsage")
plugins {
    id("com.android.application")
    // START: FlutterFire Configuration
    id("com.google.gms.google-services")
    // END: FlutterFire Configuration
    id("kotlin-android")
    // Must remain last
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.medup_art_app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    defaultConfig {
        // Unique application ID
        applicationId = "com.example.medup_art_app"

        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion

        versionCode = flutter.versionCode
        versionName = flutter.versionName

        multiDexEnabled = true   // ✅ Enable MultiDex
    }

    buildTypes {
        release {
            // You may replace this with your release keystore
            signingConfig = signingConfigs.getByName("debug")
        }
    }

    // --------------------------------------------------------
    //  ✅ FIX: Required for flutter_local_notifications
    // --------------------------------------------------------
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17

        // REQUIRED for JDK 8+ APIs used by the plugin
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }
}

flutter {
    source = "../.."
}

dependencies {
    // Required for desugaring support (must match compileOptions above)
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")


    // MultiDex support
    implementation("androidx.multidex:multidex:2.0.1")
}
