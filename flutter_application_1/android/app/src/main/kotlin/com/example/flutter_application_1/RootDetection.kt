package com.example.flutter_application_1

import java.io.File

object RootDetection {

    // Check 1: Search for SU binaries
    private fun checkSuBinaries(): Boolean {
        val paths = listOf(
            "/system/bin/su",
            "/system/xbin/su",
            "/sbin/su",
            "/system/su",
            "/vendor/bin/su",
            "/data/local/bin/su",
            "/data/local/xbin/su"
        )

        return paths.any { path ->
            File(path).exists()
        }
    }

    // Check 2: Search for dangerous root-related paths
    private fun checkDangerousPaths(): Boolean {
        val paths = listOf(
            "/system/app/Superuser.apk",
            "/system/xbin/daemonsu",
            "/data/adb/magisk",
            "/sbin/.magisk",
            "/data/adb/ksu",
            "/system/bin/.ext/.su"
        )

        return paths.any { path ->
            File(path).exists()
        }
    }

    // Check 3: Check privileged access
    private fun checkPrivilegedAccess(): Boolean {
        return try {
            val process = Runtime.getRuntime().exec("id")

            val output = process.inputStream
                .bufferedReader()
                .use { it.readText() }

            process.waitFor()

            output.contains("uid=0")
        } catch (e: Exception) {
            false
        }
    }

    // Main function
    fun isDeviceRooted(): Boolean {

        return checkSuBinaries() ||
               checkDangerousPaths() ||
               checkPrivilegedAccess()
    }
}
 