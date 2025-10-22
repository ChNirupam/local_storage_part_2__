plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.local_storage_part_2__"
    compileSdk = 36

    defaultConfig {
        applicationId = "com.example.local_storage_part_2__"
        minSdk = flutter.minSdkVersion
        targetSdk = 36
        versionCode = 1
        versionName = "1.0"
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

   buildTypes {
    release {
        // Enable code shrinking (ProGuard/R8)
        isMinifyEnabled = true
        // Enable resource shrinking
        isShrinkResources = true
        // Use default ProGuard rules (or your own)
        proguardFiles(
            getDefaultProguardFile("proguard-android-optimize.txt"),
            "proguard-rules.pro"
        )
        // Signing config (debug for testing, replace with your release key later)
        signingConfig = signingConfigs.getByName("debug")
       }
    }

}

flutter {
    source = "../.."
}
