#!/usr/bin/env bash
set -e

# Required variables
: "${APP_NAME:?APP_NAME not defined}"
: "${APK_NAME:?APK_NAME not defined}"
: "${FIREBASE_APP_ID:?FIREBASE_APP_ID not defined}"
: "${FIREBASE_TOKEN:?FIREBASE_TOKEN not defined}"

echo "🚀 Deploy Firebase - $APP_NAME"

# Install Node.js + npm
if ! command -v npm >/dev/null 2>&1; then
  echo "📦 Installing Node.js 20..."
  apt-get update
  apt-get install -y curl ca-certificates gnupg
  curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
  apt-get install -y nodejs
fi

# Get Node.js + npm versions
node --version
npm --version

# Install Firebase CLI
if ! command -v firebase >/dev/null 2>&1; then
  npm install -g firebase-tools
fi

# Local variables
APP_VERSION=$(grep '^version:' pubspec.yaml | awk '{print $2}')
COMMITS=$(git log -1 --pretty=%B)

RELEASE_NOTES="$APP_NAME - Versão: $APP_VERSION

$COMMITS"

# Deploy to Firebase App Distribution
firebase appdistribution:distribute \
  "build/app/outputs/flutter-apk/$APK_NAME" \
  --app "$FIREBASE_APP_ID" \
  --token "$FIREBASE_TOKEN" \
  --groups "time-ti" \
  --release-notes "$RELEASE_NOTES"

echo "✅ Deploy concluído para $APP_NAME"
