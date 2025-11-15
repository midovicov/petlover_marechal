plugins {
    id("com.android.application")
    id("kotlin-android")
    id("com.google.gms.google-services")
    id("dev.flutter.flutter-gradle-plugin") // لازم يبقى آخر واحد
}

import java.util.Properties
import java.io.FileInputStream

        android {
            namespace = "com.petlover.marechal"
            compileSdk = flutter.compileSdkVersion
            ndkVersion = "27.0.12077973"


            compileOptions {
                sourceCompatibility = JavaVersion.VERSION_11
                targetCompatibility = JavaVersion.VERSION_11
            }

            kotlinOptions {
                jvmTarget = JavaVersion.VERSION_11.toString()
            }

            defaultConfig {
                applicationId = "com.petlover.marechal"
                minSdk = 23
                targetSdk = flutter.targetSdkVersion
                versionCode = flutter.versionCode
                versionName = flutter.versionName
            }

            // ✅ هنا بنقرأ بيانات التوقيع
            signingConfigs {
                create("release") {
                    val keystoreProperties = Properties()
                    val keystorePropertiesFile = rootProject.file("key.properties")
                    if (keystorePropertiesFile.exists()) {
                        keystoreProperties.load(FileInputStream(keystorePropertiesFile))
                    }

                    storeFile = file(keystoreProperties["storeFile"] as String)
                    storePassword = keystoreProperties["storePassword"] as String
                    keyAlias = keystoreProperties["keyAlias"] as String
                    keyPassword = keystoreProperties["keyPassword"] as String
                }
            }

            buildTypes {
                getByName("release") {
                    isShrinkResources = false
                    isMinifyEnabled = false
                    signingConfig = signingConfigs.getByName("release")
                    proguardFiles(
                        getDefaultProguardFile("proguard-android-optimize.txt"),
                        "proguard-rules.pro"
                    )
                }
            }
        }

flutter {
    source = "../.."
}

dependencies {
    implementation(platform("com.google.firebase:firebase-bom:34.0.0"))
    implementation("com.google.firebase:firebase-analytics")
    implementation("com.google.firebase:firebase-auth")

    // باقي منتجات Firebase لو هتستخدمها...
}
