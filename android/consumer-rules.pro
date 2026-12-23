# Applied automatically to apps that use this plugin when R8 is on
# (the Flutter default for release builds).

# The native SDKs parse server responses and stored pushes by reflection, so
# their classes must keep their names and members.
-keep class euromsg.com.euromobileandroid.** { *; }
-keep class com.visilabs.** { *; }

# Optional TLS providers that OkHttp refers to but does not need.
-dontwarn org.bouncycastle.jsse.BCSSLParameters
-dontwarn org.bouncycastle.jsse.BCSSLSocket
-dontwarn org.bouncycastle.jsse.provider.BouncyCastleJsseProvider
-dontwarn org.conscrypt.Conscrypt$Version
-dontwarn org.conscrypt.Conscrypt
-dontwarn org.conscrypt.ConscryptHostnameVerifier
-dontwarn org.openjsse.javax.net.ssl.SSLParameters
-dontwarn org.openjsse.javax.net.ssl.SSLSocket
-dontwarn org.openjsse.net.ssl.OpenJSSE
