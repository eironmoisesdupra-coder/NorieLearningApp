import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Play Store upload key. Never committed: provide android/key.properties
// locally, or NORIE_ANDROID_* environment variables in CI. Without either,
// release builds fall back to the debug key (preview builds only) and the
// protected production-signing workflow re-signs the tested artifact.
val keyProperties = Properties().apply {
    val file = rootProject.file("key.properties")
    if (file.exists()) file.inputStream().use { load(it) }
}

fun signingValue(property: String, env: String): String? =
    keyProperties.getProperty(property) ?: System.getenv(env)

val uploadStoreFile = signingValue("storeFile", "NORIE_ANDROID_KEYSTORE_PATH")
val hasUploadKey = uploadStoreFile != null && file(uploadStoreFile).exists()

android {
    // Permanent identity on Google Play. Do not change after first upload.
    namespace = "ph.norielearning.app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "ph.norielearning.app"
        // 24 is required by the 3D anatomy viewer.
        minSdk = 24
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        if (hasUploadKey) {
            create("upload") {
                storeFile = file(uploadStoreFile!!)
                storePassword = signingValue("storePassword", "NORIE_ANDROID_KEYSTORE_PASSWORD")
                keyAlias = signingValue("keyAlias", "NORIE_ANDROID_KEY_ALIAS")
                keyPassword = signingValue("keyPassword", "NORIE_ANDROID_KEY_PASSWORD")
            }
        }
    }

    buildTypes {
        release {
            signingConfig = if (hasUploadKey) {
                signingConfigs.getByName("upload")
            } else {
                signingConfigs.getByName("debug")
            }
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
