#!/usr/bin/env bash
set -e

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$PROJECT_DIR"

BRANCH_NAME="${1:-main}"
BUILD_ARGS="--base-href=/"

echo "==> Starting Flutter web auto-rebuild watcher (branch: $BRANCH_NAME)"
echo "    Watching lib/ for changes..."
echo ""

# Initial build
echo "    Initial build..."
flutter build web $BUILD_ARGS

# Start docker compose
BRANCH_NAME=$BRANCH_NAME docker compose -f infra/docker-compose.dev.yml up -d

echo ""
echo "    Access:"
echo "    Local:  http://portal-store-flutter-local/"
echo "    Public: https://portal-store-flutter-local.adib-dev.com/"
echo ""

# Watch for file changes
while inotifywait -qre modify,create,delete,move lib/; do
    echo ""
    echo "==> Change detected, rebuilding..."
    flutter build web $BUILD_ARGS
    BRANCH_NAME=$BRANCH_NAME docker compose -f infra/docker-compose.dev.yml up -d nginx
    echo "==> Rebuild complete. Watching for next change..."
    echo ""
done
