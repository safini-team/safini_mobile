import java.util.Properties

plugins {
    id("com.android.application")
    id("kotlin-android")
    id("com.google.gms.google-services")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val keyLocalFile = rootProject.file("key.properties")
val keyLocalProperties = Properties()
val hasSigningFile = keyLocalFile.exists()

if (hasSigningFile) {
    keyLocalFile.inputStream().use { keyLocalProperties.load(it) }
}

val requiredSigningKeys = listOf(
    "keyAlias",
    "keyPassword",
    "storeFile",
    "storePassword",
)
val hasSigningConfig = requiredSigningKeys.all {
    !keyLocalProperties.getProperty(it).isNullOrBlank()
}

// Google Maps key for the parent's map (SAF-362). Kept out of git: each
// machine that builds a release adds MAPS_API_KEY to android/local.properties,
// CI sets the MAPS_API_KEY environment variable. Without it the app still
// builds and the map shows its "not available" state.
val localProperties = Properties().apply {
    val file = rootProject.file("local.properties")
    if (file.exists()) file.inputStream().use { load(it) }
}
val mapsApiKey = localProperties.getProperty("MAPS_API_KEY")?.trim().takeUnless { it.isNullOrEmpty() }
    ?: System.getenv("MAPS_API_KEY").orEmpty()

android {
    namespace = "com.safini.app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.safini.app"
        testInstrumentationRunner = "com.safini.app.FixtureRunner"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        // Android 8.0. The Flutter default is 24 (Android 7.0), which is
        // below what the PRD and the landing page both promise, and below
        // what the enforcement layer will need.
        minSdk = 26
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        manifestPlaceholders["mapsApiKey"] = mapsApiKey
        buildConfigField("boolean", "HAS_MAPS_KEY", if (mapsApiKey.isEmpty()) "false" else "true")
    }

    buildFeatures {
        buildConfig = true
    }

    signingConfigs {
        create("release") {
            if (hasSigningConfig) {
                keyAlias = keyLocalProperties["keyAlias"] as String
                keyPassword = keyLocalProperties["keyPassword"] as String
                storePassword = keyLocalProperties["storePassword"] as String
                storeFile = file(keyLocalProperties["storeFile"] as String)
            }
        }
        getByName("debug") {
            // Shared debug key so every dev's debug build has the same SHA-1
            // (needed for Google Sign-In's Android OAuth client to work for everyone).
            storeFile = file("debug.keystore")
            storePassword = "android"
            keyAlias = "androiddebugkey"
            keyPassword = "android"
        }
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("release")
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    // Fused location and geofencing for the parent's map (SAF-362).
    implementation("com.google.android.gms:play-services-location:21.3.0")
    // SafiniMessagingService reads the silent "sync your rules" push. The same
    // BOM firebase_core uses, so the plugin and the app share one version.
    implementation(platform("com.google.firebase:firebase-bom:34.18.0"))
    implementation("com.google.firebase:firebase-messaging")
    testImplementation("junit:junit:4.13.2")
    // The real org.json: android.jar only has stubs, and the widget day is JSON.
    testImplementation("org.json:json:20240303")
    // Legacy instrumentation APIs belong only to the synthetic test APK.
    androidTestCompileOnly(files(
        "${android.sdkDirectory}/platforms/android-${android.compileSdk}/optional/android.test.runner.jar",
        "${android.sdkDirectory}/platforms/android-${android.compileSdk}/optional/android.test.base.jar",
    ))
}
