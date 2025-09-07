android {
    namespace = "com.example.projet_final_ok"
    compileSdk = 34

    defaultConfig {
        applicationId = "com.example.projet_final_ok"
        minSdk = 21
        targetSdk = 34
        versionCode = 1
        versionName = "1.0"
    }

    // 🚨 Forcer la bonne version du NDK
    ndkVersion = "27.0.12077973"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    kotlinOptions {
        jvmTarget = "17"
    }
}
