import java.util.Properties

plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(keystorePropertiesFile.inputStream())
} else {
    val env = System.getenv()
    if (env["KEYSTORE_PATH"] != null) {
        keystoreProperties["storeFile"] = env["KEYSTORE_PATH"]
        keystoreProperties["storePassword"] = env["KEYSTORE_PASSWORD"] ?: ""
        keystoreProperties["keyAlias"] = env["KEY_ALIAS"] ?: ""
        keystoreProperties["keyPassword"] = env["KEY_PASSWORD"] ?: ""
    }
}

android {
    namespace = "com.urbex.app"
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
        applicationId = "com.urbex.app"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        create("release") {
            val storeFilePath = keystoreProperties["storeFile"] as String?
            if (!storeFilePath.isNullOrEmpty()) {
                storeFile = file(storeFilePath)
                storePassword = keystoreProperties["storePassword"] as String?
                keyAlias = keystoreProperties["keyAlias"] as String?
                keyPassword = keystoreProperties["keyPassword"] as String?
            }
        }
    }

    buildTypes {
        release {
            val hasReleaseKey = keystoreProperties["storeFile"] != null
            signingConfig = if (hasReleaseKey) {
                signingConfigs.getByName("release")
            } else {
                // NOTE: fallback to debug signing if no keystore is configured.
                signingConfigs.getByName("debug")
            }
        }
    }
}

flutter {
    source = "../.."
}
