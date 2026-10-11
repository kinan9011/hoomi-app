#!/usr/bin/env bash
#
# Run the pantry integration test suite against the staging Hoomi backend.
# Usage:
#   tool/run_pantry_integration.sh
#
# Override the staging credentials via environment:
#   PANTRY_TEST_BASE_URL=https://other.host PANTRY_TEST_EMAIL=... tool/run_pantry_integration.sh
#
set -euo pipefail

BASE_URL="${PANTRY_TEST_BASE_URL:-https://hoomi-backend.kinan.me}"
EMAIL="${PANTRY_TEST_EMAIL:-kinan@kinan.online}"
PASSWORD="${PANTRY_TEST_PASSWORD:?set PANTRY_TEST_PASSWORD to the test account password}"

cd "$(dirname "$0")/.."

flutter test integration_test/pantry_*.dart \
  --dart-define=PANTRY_TEST_BASE_URL="$BASE_URL" \
  --dart-define=PANTRY_TEST_EMAIL="$EMAIL" \
  --dart-define=PANTRY_TEST_PASSWORD="$PASSWORD"
