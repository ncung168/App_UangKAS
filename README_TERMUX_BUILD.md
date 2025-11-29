UangKAS Termux Full RN skeleton
-------------------------------

This package contains a complete React Native 0.71 skeleton prepared for Termux builds.
It includes android/ folder, gradle wrapper properties, gradlew scripts and build helpers.

IMPORTANT NOTES BEFORE BUILDING:
- You must install OpenJDK 17 in Termux.
- You must install Android SDK (command-line tools) and set ANDROID_HOME or create local.properties pointing to your SDK.
- A real gradle-wrapper.jar is NOT included due to sandbox constraints. You must run `gradle wrapper` in the android/ folder or download the gradle-wrapper.jar.
- Follow the steps below exactly.

Termux build steps (quick):
1) Move project to Termux home (recommended):
   cp -r /sdcard/Download/UangKAS_Termux_FullRN $HOME/
   cd $HOME/UangKAS_Termux_FullRN/android

2) Install required packages:
   pkg update -y
   pkg install openjdk-17 wget unzip unzip zip nodejs gradle -y

3) Set JAVA_HOME (temporary):
   export JAVA_HOME=/data/data/com.termux/files/usr/lib/jvm/java-17-openjdk
   export PATH=$JAVA_HOME/bin:$PATH

4) Ensure Android SDK is installed and local.properties points to it:
   mkdir -p $HOME/Android/Sdk
   echo "sdk.dir=$HOME/Android/Sdk" > local.properties
   # install cmdline-tools and platforms via sdkmanager (see docs)

5) Create gradle wrapper (if gradle-wrapper.jar missing):
   gradle wrapper --gradle-version 7.4.2
   chmod +x gradlew

6) Build release:
   ./gradlew clean assembleRelease --no-daemon
   # resulting APK: app/build/outputs/apk/release/app-release.apk

7) If you prefer, run the helper script from root:
   chmod +x build-release.sh
   ./build-release.sh

If you run into errors, paste the full log here and I'll help fix it.
