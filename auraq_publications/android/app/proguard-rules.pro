# ------------------------------
# ZegoCloud video/audio/calls
# ------------------------------
-keep class **.zego.** { *; }

# ------------------------------
# FlutterSound plugin
# ------------------------------
-keep class com.josephcrowell.flutter_sound_record.** { *; }
-dontwarn com.josephcrowell.flutter_sound_record.FlutterSoundRecordPlugin

# ------------------------------
# Jackson JSON
# ------------------------------
-keep class com.fasterxml.jackson.** { *; }
-dontwarn com.fasterxml.jackson.**

# ------------------------------
# Java Beans annotations
# ------------------------------
-keep class java.beans.ConstructorProperties { *; }
-keep class java.beans.Transient { *; }
-dontwarn java.beans.ConstructorProperties
-dontwarn java.beans.Transient
-dontwarn java.beans.**

# ------------------------------
# DOM classes
# ------------------------------
-keep class org.w3c.dom.bootstrap.DOMImplementationRegistry { *; }
-dontwarn org.w3c.dom.bootstrap.DOMImplementationRegistry
-dontwarn org.w3c.dom.**

# ------------------------------
# Flutter + plugins (critical!)
# ------------------------------
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.plugins.** { *; }
-keep class io.flutter.embedding.** { *; }
-keep class io.flutter.** { *; }

# Local Auth plugin
-keep class io.flutter.plugins.localauth.** { *; }
-dontwarn io.flutter.plugins.localauth.**

# Path Provider plugin
-keep class io.flutter.plugins.pathprovider.** { *; }

# Android biometric API
-keep class androidx.biometric.** { *; }
-dontwarn androidx.biometric.**

# ------------------------------
# Play Core + Split Install + Integrity (fix SplitInstallManager etc)
# ------------------------------
-keep class com.google.android.play.core.splitinstall.** { *; }
-keep class com.google.android.play.core.splitcompat.** { *; }
-keep class com.google.android.play.core.tasks.** { *; }
-keep class com.google.android.play.core.common.** { *; }
-keep class com.google.android.play.integrity.** { *; }
-dontwarn com.google.android.play.**

-dontwarn com.stripe.android.pushProvisioning.PushProvisioningActivity$g
-dontwarn com.stripe.android.pushProvisioning.PushProvisioningActivityStarter$Args
-dontwarn com.stripe.android.pushProvisioning.PushProvisioningActivityStarter$Error
-dontwarn com.stripe.android.pushProvisioning.PushProvisioningActivityStarter
-dontwarn com.stripe.android.pushProvisioning.PushProvisioningEphemeralKeyProvider
