# My Love — Flutter Birthday Experience

A public, customizable starter for a birthday-surprise experience, built with Flutter and Dart. This repository contains generic demo content only.

## Included
- Animated welcome screen and responsive layout
- Demo access gate
- 3–2–1 countdown and birthday reveal
- Premium dark visual theme with liquid-glass components
- Reusable cards, buttons, background effects, and shared widgets
- Sample home screen and private-corner placeholder
- Flutter Web GitHub Actions workflow

## Run locally
Install Flutter stable, then run:

```bash
flutter pub get
flutter run -d chrome
```

Build and test:

```bash
flutter analyze
flutter test
flutter build web --release
```

## Personalize
- Change generic headings and messages in `lib/screens/`.
- Add images you own to `assets/images/`.
- Add audio you own to `assets/audio/` and declare it in `pubspec.yaml` before using it.
- Replace placeholder cards with your own gallery, project, and letter sections.

## Security and privacy
The access screen accepts any non-empty username and password. It is a UI demonstration, **not authentication**. Do not use it to protect private content. A Flutter Web app is delivered to visitors' browsers; never embed passwords, API secrets, private messages, personal photos, or confidential recordings in a public build.

This repository intentionally excludes all personal media and private material from the original project. Add only content you own or have permission to publish.

## License
No license is granted by default. Add an appropriate license only after confirming rights to all included code and assets.
