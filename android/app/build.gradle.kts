import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    id("kotlin-android")
    id("com.google.gms.google-services")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Signing config: env vars (CI) take precedence; key.properties file is local-dev fallback.
// CI injects: KEY_STORE_PATH, STORE_PASSWORD, KEY_ALIAS, KEY_PASSWORD
val keystorePropertiesFile = rootProject.file("key.properties")
val keystoreProperties = Properties()
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

fun signingProp(envKey: String, fileKey: String): String? =
    System.getenv(envKey) ?: keystoreProperties[fileKey] as String?

val releaseStoreFile   = signingProp("KEY_STORE_PATH",  "storeFile")
val releaseStorePass   = signingProp("STORE_PASSWORD",  "storePassword")
val releaseKeyAlias    = signingProp("KEY_ALIAS",       "keyAlias")
val releaseKeyPass     = signingProp("KEY_PASSWORD",    "keyPassword")
// Host for verified App Links and passkeys (APP_LINK_HOST in configs/env.props).
val envProps = Properties().apply {
    val f = rootProject.file("../configs/env.props")
    if (f.exists()) f.inputStream().use { load(it) }
}
val appLinkHost = envProps.getProperty("APP_LINK_HOST")?.trim().takeUnless { it.isNullOrEmpty() }
    ?: "hoomi-backend.kinan.me"

val hasReleaseKeystore = listOf(releaseStoreFile, releaseStorePass, releaseKeyAlias, releaseKeyPass).all { !it.isNullOrBlank() }

kotlin {
    compilerOptions {
        jvmTarget.set(org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17)
    }
}

android {
    namespace = "com.swovo.hoomi"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
        isCoreLibraryDesugaringEnabled = true
    }

    defaultConfig {
        applicationId = "com.swovo.hoomi"
        // sentry_flutter 10.x requires API 26 (Android 8.0).
        minSdk = maxOf(flutter.minSdkVersion, 26)
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        manifestPlaceholders["appLinkHost"] = appLinkHost
    }

    signingConfigs {
        if (hasReleaseKeystore) {
            create("release") {
                storeFile = file(releaseStoreFile!!)
                storePassword = releaseStorePass!!
                keyAlias = releaseKeyAlias!!
                keyPassword = releaseKeyPass!!
            }
        }
    }

    buildTypes {
        release {
            // Never sign a release with the debug key: the build fails in
            // gradle.taskGraph.whenReady below when the keystore is missing.
            if (hasReleaseKeystore) {
                signingConfig = signingConfigs.getByName("release")
            }
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }
}

// Fail loudly (only when a release task is actually in the graph) instead of
// silently signing with the debug key. Debug/profile builds and `flutter run`
// are unaffected.
gradle.taskGraph.whenReady {
    val buildingRelease = allTasks.any {
        it.project == project && it.name.contains("Release", ignoreCase = true)
    }
    if (buildingRelease) {
        if (!hasReleaseKeystore) {
            throw GradleException(
                "Release signing is not configured. Set KEY_STORE_PATH, STORE_PASSWORD, " +
                    "KEY_ALIAS and KEY_PASSWORD (CI) or create android/key.properties " +
                    "(storeFile, storePassword, keyAlias, keyPassword; see android/SIGNING.md). " +
                    "Release builds are never signed with the debug key."
            )
        }
        if (!file(releaseStoreFile!!).exists()) {
            throw GradleException("Release keystore not found at '$releaseStoreFile'. Check KEY_STORE_PATH / key.properties storeFile.")
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}
