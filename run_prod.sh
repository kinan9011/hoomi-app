#!/usr/bin/env bash
# Run Hoomi in prod mode — targets production backend.
# Set SENTRY_DSN in your environment before running.
flutter run \
  --dart-define=DEFAULT_BASE_URL=https://hoomi-backend.kinan.me \
  --dart-define=APP_ENV=prod \
  --dart-define=SENTRY_DSN="${SENTRY_DSN:-}" \
  "$@"
