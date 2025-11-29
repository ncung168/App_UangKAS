#!/data/data/com.termux/files/usr/bin/bash
set -e
echo "=== UangKAS Termux Full RN - Build helper ==="
echo "1) Ensure Java 17 is installed and active:"
export JAVA_HOME=/data/data/com.termux/files/usr/lib/jvm/java-17-openjdk
export PATH=$JAVA_HOME/bin:$PATH
echo "JAVA_HOME set to $JAVA_HOME"

echo "2) Ensure Android SDK exists and local.properties points to it:"
if [ ! -d "$HOME/Android/Sdk" ]; then
  echo "Create Android SDK folder at $HOME/Android/Sdk and install commandline tools + platform-tools"
  exit 1
fi
echo "Using Android SDK: $HOME/Android/Sdk"
echo "Writing local.properties"
echo "sdk.dir=$HOME/Android/Sdk" > android/local.properties

cd android

# generate wrapper if missing
if [ ! -f gradle/wrapper/gradle-wrapper.jar ] || [ ! -f gradle/wrapper/gradle-wrapper.properties ]; then
  echo "Generating gradle wrapper (requires 'gradle' installed)."
  gradle wrapper --gradle-version 7.4.2 || true
fi

chmod +x gradlew || true

# create keystore if missing
if [ ! -f app/uangkas.keystore ] || [ ! -s app/uangkas.keystore ]; then
  echo "Generating a temporary keystore (password uangkas123)."
  keytool -genkeypair -v -keystore app/uangkas.keystore -alias uangkas -keyalg RSA -keysize 2048 -validity 10000 -storepass uangkas123 -keypass uangkas123 -dname "CN=UangKAS, OU=Dev, O=UangKAS, L=ID, S=ID, C=ID" || true
fi

echo "Starting Gradle build..."
if [ -f ./gradlew ]; then
  ./gradlew clean assembleRelease --no-daemon
else
  gradle clean assembleRelease --no-daemon
fi

APK=app/build/outputs/apk/release/app-release.apk
if [ -f "$APK" ]; then
  cp "$APK" /sdcard/Download/UangKAS_FullRN.apk || true
  echo "APK copied to /sdcard/Download/UangKAS_FullRN.apk"
else
  echo "Build finished but APK not found. Check Gradle logs."
  exit 1
fi
