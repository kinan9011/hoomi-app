#!/usr/bin/env bash
# Run Hoomi in dev mode — targets local backend.
flutter run \
  --dart-define=DEFAULT_BASE_URL=http://localhost:8000 \
  --dart-define=APP_ENV=dev \
  "$@"
