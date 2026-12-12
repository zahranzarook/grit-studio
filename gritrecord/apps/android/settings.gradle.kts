// GritRecord for Android: records the screen with MediaProjection and sends it to the paired GritRecord over the local network.
// Build with the wrapper in this folder: ./gradlew :app:assembleDebug (apps/android/README.md).

pluginManagement {
    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}

dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories {
        google()
        mavenCentral()
    }
}

rootProject.name = "GritRecord"
include(":app")
