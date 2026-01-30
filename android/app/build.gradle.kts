android {
    compileSdkVersion 33

    defaultConfig {
        applicationId "com.example.medicinerem"
        minSdkVersion 21
        targetSdkVersion 33
        versionCode 1
        versionName "1.0"
        multiDexEnabled true
    }

    compileOptions {
        sourceCompatibility JavaVersion.VERSION_1_8
        targetCompatibility JavaVersion.VERSION_1_8
        coreLibraryDesugaringEnabled true
    }
}
dependencies {
    implementation "androidx.core:core-ktx:1.10.1"  // make sure this matches your project
    coreLibraryDesugaring 'com.android.tools:desugar_jdk_libs:2.0.3'

    // ... other dependencies
}
