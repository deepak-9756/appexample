# ZegoCloud SDK and related internal packages
-keep class im.zego.** { *; }
-keep class com.zego.** { *; }
-keep class com.zego_zpns.** { *; }

# Required native JNI methods
-keepclasseswithmembers class * {
    native <methods>;
}

# Required classes for Jackson/Conscrypt (R8 errors)
-keep class java.beans.ConstructorProperties { *; }
-keep class java.beans.Transient { *; }
-keep class org.conscrypt.** { *; }
-keep class org.w3c.dom.bootstrap.DOMImplementationRegistry { *; }

# Avoid warnings
-dontwarn java.beans.**
-dontwarn org.conscrypt.**
-dontwarn org.w3c.dom.bootstrap.**
