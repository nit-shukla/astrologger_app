-dontwarn com.google.errorprone.annotations.CanIgnoreReturnValue
-dontwarn com.google.errorprone.annotations.CheckReturnValue
-dontwarn com.google.errorprone.annotations.Immutable
-dontwarn com.google.errorprone.annotations.RestrictedApi

# Keep Razorpay SDK classes
-keep class com.razorpay.** { *; }
-keepattributes *Annotation*
-dontwarn com.razorpay.**

# Keep annotations used by Razorpay
-keep class proguard.annotation.Keep { *; }
-keep class proguard.annotation.KeepClassMembers { *; }



# Kotlin coroutines, serialization, reflection safety
-dontwarn kotlin.**
-keep class kotlin.** { *; }
-keepclassmembers class kotlin.** { *; }
-keepclassmembers class kotlinx.** { *; }

# Jetpack / AndroidX keep rules
-keep class androidx.lifecycle.** { *; }
-dontwarn androidx.lifecycle.**

# Flutter plugin entry points
-keep class io.flutter.plugins.** { *; }
-keep class io.flutter.embedding.engine.FlutterEngine { *; }

# Needed for some plugins like firebase, zego, etc.
-keep class com.zegocloud.** { *; }
-dontwarn com.zegocloud.**
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**

# Prevent removal of entry points
-keepclassmembers class * {
   public <init>(...);
}

# Annotations safety
-keepattributes *Annotation*

# Prevent R8 from stripping JavaBeans and Conscrypt (used by okhttp/jackson)
-dontwarn java.beans.**
-keep class java.beans.** { *; }

-dontwarn org.conscrypt.**
-keep class org.conscrypt.** { *; }

# W3C DOM
-dontwarn org.w3c.dom.bootstrap.**
-keep class org.w3c.dom.bootstrap.** { *; }

-dontwarn com.google.errorprone.annotations.CanIgnoreReturnValue
-dontwarn com.google.errorprone.annotations.CheckReturnValue
-dontwarn com.google.errorprone.annotations.Immutable
-dontwarn com.google.errorprone.annotations.RestrictedApi

# Keep Razorpay SDK classes
-keep class com.razorpay.** { *; }
-keepattributes *Annotation*
-dontwarn com.razorpay.**

# Keep annotations used by Razorpay
-keep class proguard.annotation.Keep { *; }
-keep class proguard.annotation.KeepClassMembers { *; }



# Kotlin coroutines, serialization, reflection safety
-dontwarn kotlin.**
-keep class kotlin.** { *; }
-keepclassmembers class kotlin.** { *; }
-keepclassmembers class kotlinx.** { *; }

# Jetpack / AndroidX keep rules
-keep class androidx.lifecycle.** { *; }
-dontwarn androidx.lifecycle.**

# Flutter plugin entry points
-keep class io.flutter.plugins.** { *; }
-keep class io.flutter.embedding.engine.FlutterEngine { *; }

# Needed for some plugins like firebase, zego, etc.
-keep class com.zegocloud.** { *; }
-dontwarn com.zegocloud.**
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**

# Prevent removal of entry points
-keepclassmembers class * {
   public <init>(...);
}

# Annotations safety
-keepattributes *Annotation*

# Prevent R8 from stripping JavaBeans and Conscrypt (used by okhttp/jackson)
-dontwarn java.beans.**
-keep class java.beans.** { *; }

-dontwarn org.conscrypt.**
-keep class org.conscrypt.** { *; }

# W3C DOM
-dontwarn org.w3c.dom.bootstrap.**
-keep class org.w3c.dom.bootstrap.** { *; }


# Awesome Notifications
-keep class me.carda.awesome_notifications.** { *; }
-dontwarn me.carda.awesome_notifications.**

# Zego
-keep class im.zego.** { *; }
-dontwarn im.zego.**
