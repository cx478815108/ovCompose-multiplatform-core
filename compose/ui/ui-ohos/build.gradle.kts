import org.jetbrains.kotlin.gradle.plugin.mpp.KotlinNativeTarget

plugins {
    id("AndroidXPlugin")
    id("kotlin-multiplatform")// 确保使用正确的 Kotlin 版本
}

kotlin {
    ohosArm64() {
        configureCInterop(this, isDevice = true)
    }
}

fun configureCInterop(target: KotlinNativeTarget, isDevice: Boolean) {

    val frameworkName = "OhosUtils"
    val libraryName = "lib${frameworkName}"
    val sdkName =  if (isDevice) {
        "ohosphone"
    } else {
        "ohossimulator"
    }

    val buildDir = File(project.buildDir, "objc/${name}/${sdkName}.xcarchive/${frameworkName}")
    val frameworkPath = File(buildDir, "$libraryName.a") // 注意: Kotlin 用文件分隔符的卷名写法，与 Groovy 略有不同
    val sourceProject = file("src/nativeInterop/nativeMain")

    val taskConfig = "${frameworkName}ConfigureCMake"
    val taskBuild = "${frameworkName}BuildCMake"

    val compilerArgs = listOf(
        "-include-binary", frameworkPath.toString()
    )

    val userHome = File(System.getProperty("user.home"))
    val sdkNative = File("$userHome/.konan/dependencies/native-10-ohos-macos-aarch64")
    val cmakePath = File(sdkNative, "/build-tools/cmake/bin/cmake")

    target.compilations.getByName("main") {

        tasks.register<Exec>(taskConfig) {
            group = "build"
            description = "Configures CMake"
            commandLine(
                cmakePath.absolutePath,
                "-S", sourceProject,
                "-B", buildDir,
                "-GNinja",
                "-DCMAKE_TOOLCHAIN_FILE=$sdkNative/build/cmake/ohos.toolchain.cmake",
                "-DOHOS_ARCH=arm64-v8a",
                "-DOHOS_PLATFORM=OHOS"
            )
        }

        tasks.register<Exec>(taskBuild) {
            group = "build"
            description = "Builds the CMake project"
            dependsOn(taskConfig)
            commandLine(cmakePath.absolutePath, "--build", buildDir)
        }

        println("compileTaskProvider.name = ${compileTaskProvider.name}")
        tasks[compileTaskProvider.name].apply {
            dependsOn(taskBuild)
            inputs.file(frameworkPath).withPropertyName("${frameworkName}-${sdkName}-static-lib")
        }
    }

    val libOhosUtils by target.compilations.getByName("main").cinterops.creating {
        val interopPath = "src/nativeInterop/cinterop"
        defFile(project.file("$interopPath/$libraryName.def"))
        includeDirs(project.file(interopPath))
        linkerOpts("-L$buildDir", "-l$frameworkName")
    }

    target.compilations.all {
        compilerOptions.options.apply {
            optIn.addAll(
                "kotlinx.cinterop.ExperimentalForeignApi",
                "kotlin.experimental.ExperimentalNativeApi",
            )
        }
    }

    target.binaries.all {
        freeCompilerArgs += compilerArgs
    }

    target.compilations.all {
        kotlinOptions {
            freeCompilerArgs += compilerArgs
        }
    }
}