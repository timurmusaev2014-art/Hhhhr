#!/usr/bin/env bash
set -euo pipefail

if ! command -v gradle >/dev/null 2>&1; then
  echo "Gradle 8.9+ is required. Install Gradle and Android SDK Platform 35 first." >&2
  exit 1
fi

gradle --version
exec gradle --no-daemon assembleDebug
