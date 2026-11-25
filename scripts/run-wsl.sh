#!/usr/bin/env bash
# Starts the Instakill backend in WSL using the PostgreSQL profile.
# Usage: ./scripts/run-wsl.sh
set -euo pipefail

dir="$(cd "$(dirname "$0")/.." && pwd)"
cd "$dir/backend"

if [ ! -f "./gradlew" ]; then
  echo "gradlew not found. Run ./scripts/bootstrap-gradle.sh first."
  exit 1
fi

chmod +x ./gradlew

echo "Starting Instakill backend with PostgreSQL profile..."
./gradlew bootRun --args='--spring.profiles.active=postgres'
