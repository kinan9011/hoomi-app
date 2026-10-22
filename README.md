# hoomi_app

[![CI](https://github.com/kinan9011/hoomi_app/actions/workflows/ci.yml/badge.svg)](https://github.com/kinan9011/hoomi_app/actions/workflows/ci.yml)

Hoomi App

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Build config

Build-time settings (server URL, Sentry DSN, certificate pin, store id, ...)
live in `configs/env.props`, which is git-ignored. Create it from the template:

```bash
cp configs/env.example.props configs/env.props   # or: task env:setup
flutter run --dart-define-from-file=configs/env.props
flutter build appbundle --dart-define-from-file=configs/env.props
```

Leave `DEFAULT_BASE_URL` empty for store builds: the app ships without a
server and users connect their own. CI writes the file from the
`ENV_PROPS` secret. Every key is documented in `configs/env.example.props` and
read in `lib/core/env.dart`.
