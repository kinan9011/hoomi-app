# Flutter — keep generated class names
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.**  { *; }
-keep class io.flutter.plugins.**  { *; }

# Sentry — keep stack trace symbols
-keepattributes *Annotation*
-keepattributes SourceFile,LineNumberTable
-keep public class * extends java.lang.Exception
-keep class io.sentry.** { *; }

# Dio / OkHttp — keep serialization
-keepattributes Signature
-keepattributes *Annotation*
-dontwarn okhttp3.**
-dontwarn okio.**

# Freezed / json_serializable — keep generated fromJson/toJson
-keepclassmembers class * {
    @com.google.gson.annotations.SerializedName <fields>;
}

# Keep R8 from removing Dart isolate entry points
-keep class com.google.crypto.tink.** { *; }

# ML Kit text recognition: only the bundled Latin model is used; the optional
# Chinese/Devanagari/Japanese/Korean option classes are referenced but not shipped.
-dontwarn com.google.mlkit.vision.text.chinese.**
-dontwarn com.google.mlkit.vision.text.devanagari.**
-dontwarn com.google.mlkit.vision.text.japanese.**
-dontwarn com.google.mlkit.vision.text.korean.**

# Flutter deferred components (Play Core split install) are not used.
-dontwarn com.google.android.play.core.**
