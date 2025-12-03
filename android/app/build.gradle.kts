
plugins {
    id("com.android.application")
    id("kotlin-android")
    id("com.google.gms.google-services")    // REQUIRED for Google Sign-In + google-services.json
    // Flutter plugin MUST be last
    id("dev.flutter.flutter-gradle-plugin")
}
android {
    namespace = "com.zapmytripb2b"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    // ⭐ Use the SAME keystore as your OLD Android app
    signingConfigs {
        create("release") {
            storeFile = file("../key/voyazerb2b")
            storePassword = "zapmytripb2b"
            keyAlias = "b2b"
            keyPassword = "zapmytripb2b"
        }
        getByName("debug") {
            storeFile = file("../key/voyazerb2b")
            storePassword = "zapmytripb2b"
            keyAlias = "b2b"
            keyPassword = "zapmytripb2b"
        }
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.zapmytripb2b"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        multiDexEnabled = true
    }


    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }

}

dependencies {
    // ⭐ MUST include Play Services Auth for Android Google Login fallback
    implementation("com.google.android.gms:play-services-auth:20.7.0")

    // analytics+firebase (optional but recommended)
    implementation("com.google.firebase:firebase-analytics")
}

flutter {
    source = "../.."
}
