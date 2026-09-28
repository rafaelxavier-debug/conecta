#!/usr/bin/env bash
set -euo pipefail

if [ -z "${FLAVOR:-}" ]; then
	echo "❌ FLAVOR not defined"
	exit 1
fi

FLUTTER_VERSION="3.41.7"

echo "🛠️ Build Flutter - Flavor: $FLAVOR"

# Gradle Cache
export GRADLE_OPTS="-Xmx2048m -XX:MaxMetaspaceSize=512m"
export JAVA_OPTS="-Xmx2048m"

# Flutter Version
if ! flutter --version | head -1 | grep -q "Flutter $FLUTTER_VERSION"; then
	flutter --version
	echo "❌ Flutter version must be $FLUTTER_VERSION"
	exit 1
fi

flutter --version

# Download Dependencies
flutter pub get

# Build APK + AAB
flutter build apk --flavor "$FLAVOR" -t lib/main.dart --debug

echo "✅ Build completed for $FLAVOR"
