# Setup

## Requirements

- Flutter 3.24.5 (CI pins it; Dart 3). `pubspec.lock` is committed, so
  `flutter pub get` resolves the same versions as CI.
- Node 18 or newer, only for `node test/api_check.mjs`.
- Android: Java 17 (the Gradle 7.5 / AGP 7.3 build does not run on Java
  21) and an Android SDK with platform 34. The Gradle wrapper is not
  committed; Flutter generates it on the first Android build.
- iOS: macOS with Xcode 16 and CocoaPods.

The `android/`, `ios/` and `web/` folders are complete, so no
`flutter create` step is needed. There are no desktop builds, and `web/` has
no icons.

## Develop

```bash
flutter pub get
flutter run -d chrome        # or a device from `flutter devices`
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
node test/api_check.mjs
```

These are the checks CI runs (`.github/workflows/flutter-ci.yml`), plus the
API self-check.

Run locally, the web build has no `/api/search` beside it and falls back to
the offline set; Android and iOS builds call the live API.

Landing page: `python3 -m http.server --directory site 8080`. Its "Open the
app" link (`/app/`) only works on a deployment.

## Release builds

```bash
flutter build apk --release
flutter build ios --release --no-codesign   # macOS only
flutter build web --release
```

Release APKs are signed with the debug key (`android/app/build.gradle`). Set
up your own signing before publishing to a store.

## Deploy (Vercel)

The live site is https://peace-ai-omega.vercel.app. `vercel.json`:

- install: shallow-clones Flutter 3.24.5 into `.flutter/` and runs
  `flutter pub get`;
- build: `flutter build web --release --base-href /app/ --no-web-resources-cdn`,
  then assembles `public/` with `site/` at the root and the web build in
  `app/`. `--no-web-resources-cdn` bundles CanvasKit so the app loads
  nothing from third-party hosts;
- `api/search.mjs` and `api/mcp.mjs` are deployed as functions. They need no
  environment variables.
