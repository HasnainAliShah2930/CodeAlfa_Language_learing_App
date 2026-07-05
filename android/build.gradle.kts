allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

subprojects {
    afterEvaluate {
        if (project.hasProperty("android")) {
            val android = project.extensions.findByName("android")
            if (android != null) {
                try {
                    val getCompileSdk = android::class.java.getMethod("getCompileSdkVersion")
                    val setCompileSdk = android::class.java.getMethod("compileSdkVersion", Int::class.java)
                    val compileSdk = getCompileSdk.invoke(android)
                    
                    // Force compileSdk to 36 if it's lower than 36
                    if (compileSdk is Int && compileSdk < 36) {
                        setCompileSdk.invoke(android, 36)
                    } else if (compileSdk is String && compileSdk.startsWith("android-")) {
                        val version = compileSdk.substringAfter("android-").toIntOrNull()
                        if (version != null && version < 36) {
                            setCompileSdk.invoke(android, 36)
                        }
                    } else if (compileSdk == 33 || compileSdk == 34 || compileSdk == 35) {
                         setCompileSdk.invoke(android, 36)
                    }
                } catch (e: Exception) {
                    // Ignore failures
                }
            }
        }
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
