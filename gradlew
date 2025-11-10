#!/usr/bin/env sh
# Minimal gradlew script placeholder. On CI the real Gradle Wrapper JAR should be present or runner should have Gradle.
DIR="$(cd "$(dirname "$0")"; pwd)"
if [ -f "$DIR/gradle/wrapper/gradle-wrapper.jar" ]; then
  java -jar "$DIR/gradle/wrapper/gradle-wrapper.jar" "$@"
else
  echo "gradle-wrapper.jar not found. If running locally, run 'gradle wrapper' or install Gradle on the runner."
  exit 1
fi
