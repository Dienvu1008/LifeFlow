import java.time.Year

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// UX3 (ADR-0110): the launcher icon shows a year. Each year has its own
// resource set in src/icons/<year>/res (generated from the owner's artwork by
// test/app_icon/generate_app_icons_test.dart); the build adds the set of the
// current year, or of -Plifeflow.iconYear=<year>. A year without a set uses
// the newest set before it (after the last set: the last; before the first:
// the first). No activity-alias (owner decision).
fun pickIconYear(requested: Int, available: List<Int>): Int {
    require(available.isNotEmpty()) { "no launcher icon sets in src/icons" }
    val sorted = available.sorted()
    return sorted.lastOrNull { it <= requested } ?: sorted.first()
}
val iconYear: Int = pickIconYear(
    (findProperty("lifeflow.iconYear") as String?)?.toInt() ?: Year.now().value,
    file("src/icons").listFiles { f -> f.isDirectory && f.name.matches(Regex("\\d{4}")) }
        ?.map { it.name.toInt() }
        .orEmpty(),
)
logger.lifecycle("LifeFlow launcher icon year: $iconYear")
tasks.register("printIconYear") {
    doLast { println("iconYear=$iconYear") }
}

android {
    namespace = "app.lifeflow.lifeflow_app"
    sourceSets {
        getByName("main") {
            res.srcDir("src/icons/$iconYear/res")
        }
    }
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        // flutter_local_notifications (P02 T7) needs core library desugaring.
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "app.lifeflow.lifeflow_app"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        // S5-5b (ADR-0163): a measuring build installs beside the real app,
        // with its own package and data (LIFEFLOW_ANDROID_ID_SUFFIX=.perf).
        // Unset, the app is the one users have.
        System.getenv("LIFEFLOW_ANDROID_ID_SUFFIX")?.takeIf { Regex("^\\.[a-z]+$").matches(it) }?.let {
            applicationIdSuffix = it
        }
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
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

dependencies {
    // Same pin as spike S-05.
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}
