# FAST FOOD

Arabic-first food ordering and delivery application built with Flutter.

## Current status

**Version:** 0.1.0 — foundation / UI prototype

The first milestone includes:
- Arabic RTL application shell and Material 3 theme
- Home screen with food categories and sample menu items
- Add-to-cart interaction and quantity controls
- Cart subtotal display
- Profile placeholder
- GitHub Actions workflow for Android APK builds

## Run locally

Install the Flutter stable SDK, then:

```bash
flutter pub get
flutter analyze
flutter run
```

## Build Android APK

```bash
flutter build apk --release
```

Or run the **Build Android APK** workflow from GitHub Actions. The generated APK is uploaded as the `fast-food-android` artifact.

## Planned milestones

1. Authentication (phone number and Google)
2. Firebase / Firestore data model and security rules
3. Restaurant and menu management
4. Checkout, delivery fee calculation and cash on delivery
5. Restaurant dashboard and order lifecycle
6. Courier mode, location sharing and order tracking
7. Push notifications, ratings and admin tools

## Backend configuration

Firebase and Google Maps are intentionally not connected yet. Add project-specific configuration and secure credentials before enabling production authentication, storage, maps or live orders. Never commit service-account keys or private API secrets.
