#!/bin/sh
# Gradle Wrapper Script
# This script is used to run the Gradle build

PROJECT_DIR=$(cd "$(dirname "$0")" && pwd)
GRADLE_HOME=/home/nday/Unduhan/brahma_jadx/gradle-8.5

# Set JAVA_HOME to use Android Studio's JBR
export JAVA_HOME=/snap/android-studio/current/jbr

# Run gradle
exec "$GRADLE_HOME/bin/gradle" -Pgradle.user.home="$PROJECT_DIR/.gradle" "$@"
