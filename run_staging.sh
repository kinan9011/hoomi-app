#!/usr/bin/env bash
# Run Hoomi in staging mode — targets staging backend.
flutter run \
  --dart-define=DEFAULT_BASE_URL=https://staging.api.hoomi.app \
  --dart-define=APP_ENV=staging \
  "$@"
