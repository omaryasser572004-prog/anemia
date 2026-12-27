import org.gradle.api.tasks.compile.JavaCompile
import org.jetbrains.kotlin.gradle.dsl.JvmTarget
import org.jetbrains.kotlin.gradle.tasks.KotlinCompile

allprojects {
    repositories {
        maven(url = uri("${rootDir}/local_maven"))
        google()
        mavenCentral()
    }
}

extra["compileSdk"] = 34
extra["targetSdk"] = 34
extra["minSdk"] = 26
extra["javaVersion"] = JavaVersion.VERSION_17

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
    project.evaluationDependsOn(":app")
}

gradle.projectsEvaluated {
    subprojects {
        val javaTarget =
            tasks.withType(JavaCompile::class.java)
                .mapNotNull { task -> task.targetCompatibility }
                .firstOrNull { it.isNotBlank() }
                ?: JavaVersion.VERSION_17.toString()
        val jvmTarget =
            runCatching { JvmTarget.fromTarget(javaTarget) }
                .recoverCatching { JvmTarget.fromTarget(javaTarget.removePrefix("1.")) }
                .getOrElse { JvmTarget.JVM_17 }
        tasks.withType(KotlinCompile::class.java).configureEach {
            compilerOptions.jvmTarget.set(jvmTarget)
        }
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
