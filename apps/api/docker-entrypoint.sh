#!/bin/sh
set -e

APP_DIR="${APP_DIR:-/workspace/apps/api}"

if [ ! -d "$APP_DIR" ]; then
  APP_DIR="/app"
fi

# Ensure we execute from the API workspace directory after monorepo builds.
cd "$APP_DIR"

exec "$@"
