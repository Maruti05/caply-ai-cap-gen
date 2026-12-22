# Add project specific ProGuard rules here.
# By default, the flags in this file are appended to flags specified
# in C:\Users\mangr\AppData\Local\Android\Sdk/tools/proguard/proguard-android.txt
# You can edit the include path and order by changing the proguardFiles
# directive in build.gradle.kts.
#
# For more details, see
#   http://developer.android.com/guide/developing/tools/proguard.html

# Add any custom rules here
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.embedding.** { *; }
-keep class io.flutter.plugins.** { *; }
-keep class com.google.firebase.** { *; }

# Flutter Play Store Split Application / Deferred Components
-dontwarn com.google.android.play.core.splitcompat.**
-dontwarn com.google.android.play.core.splitinstall.**
-dontwarn com.google.android.play.core.tasks.**
-dontwarn com.google.android.play.core.common.**

# Keep AndroidX's edge-to-edge entry point as a real, un-renamed call site.
# Without this, R8 inlines MainActivity's enableEdgeToEdge() call and renames
# androidx.activity.EdgeToEdge, so Play Console's static check cannot find it
# and keeps showing "Edge-to-edge may not display for all users".
-keep class androidx.activity.EdgeToEdge {
    public static *** enable*(...);
}
-keepnames class androidx.activity.ComponentActivity
-keepnames class androidx.activity.SystemBarStyle

