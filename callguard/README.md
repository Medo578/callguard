# CallGuard — Phone Number Identification Platform

A cross-platform Flutter application for identifying, reporting, and blocking spam phone numbers. CallGuard leverages community-driven reports, business directory profiles, and real-time reputation scoring to protect users from unwanted calls and SMS.

---

## Features

- **Real-Time Caller Identification** — Identify incoming calls using phone number lookup and reputation scoring.
- **Spam Reporting** — Users can report spam, scam, telemarketer, or robocall numbers.
- **Community-Driven Database** — Aggregate reports to build a live reputation for every number.
- **Business Directory** — Verified business profiles with name, category, address, and website.
- **Block List Management** — Personal block lists synced across devices.
- **Reverse Phone Lookup** — Search any number to see its reputation and user feedback.
- **Offline Support** — Cached lookups and queued reports when connectivity is unavailable.
- **Multi-Platform** — Android, iOS, and Web (admin panel).

---

## Tech Stack

| Layer             | Technology                                                       |
| ----------------- | ---------------------------------------------------------------- |
| **Framework**     | Flutter 3.x / Dart 3.x                                           |
| **State Mgmt**    | Riverpod 2.x (code generation with `riverpod_annotation`)         |
| **Architecture**  | Clean Architecture + Feature-first structure                     |
| **Backend**       | Firebase Firestore, Firebase Auth, Firebase Storage              |
| **Serverless**    | Firebase Cloud Functions (Node.js 20 / TypeScript)               |
| **Routing**       | GoRouter                                                         |
| **DI**            | Riverpod `Provider` / `family` / `autoDispose`                   |
| **Analytics**     | Firebase Analytics + Crashlytics                                 |
| **Security**      | Firebase App Check, Firestore Security Rules                     |
| **CI/CD**         | GitHub Actions                                                   |

---

## Architecture Overview

```
┌─────────────────────────────────────────────────────────────────────┐
│                        Presentation Layer                           │
│  (Widgets, Pages, ViewModels via Riverpod Notifier/AsyncNotifier)  │
├─────────────────────────────────────────────────────────────────────┤
│                         Domain Layer                                │
│    (Use Cases, Entities, Repository Interfaces)                    │
├─────────────────────────────────────────────────────────────────────┤
│                          Data Layer                                 │
│  (Repositories Impl, DataSources — Firebase, Local, Cache)         │
└─────────────────────────────────────────────────────────────────────┘
```

- **Presentation** depends only on **Domain**.
- **Data** depends only on **Domain**.
- The **Domain** layer has zero external dependencies.

---

## Project Structure

```
lib/
├── core/                  # Shared utilities, constants, extensions, theme
│   ├── constants/
│   ├── errors/
│   ├── network/
│   ├── theme/
│   └── utils/
├── features/
│   ├── auth/              # Authentication (login, register, phone OTP)
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   ├── caller_id/         # Incoming call identification
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   ├── reporting/         # Submit & view spam reports
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   ├── block_list/        # User block list management
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   ├── search/            # Reverse phone lookup
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   └── business/          # Business profiles & directory
│       ├── data/
│       ├── domain/
│       └── presentation/
├── app.dart               # MaterialApp + GoRouter setup
├── bootstrap.dart         # Initialization & DI wiring
└── main.dart              # Entry point
```

---

## Getting Started

### Prerequisites

- Flutter SDK 3.x ([install guide](https://docs.flutter.dev/get-started/install))
- Dart 3.x (bundled with Flutter)
- A Firebase project ([console](https://console.firebase.google.com))
- Node.js 20+ (for Cloud Functions)
- Android Studio or Xcode (for device emulators)

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/your-org/callguard.git
cd callguard

# 2. Install Flutter dependencies
flutter pub get

# 3. Install Cloud Functions dependencies
cd functions
npm install
cd ..
```

### Firebase Setup

1. Create a new Firebase project at [console.firebase.google.com](https://console.firebase.google.com).
2. Enable **Firestore Database** (start in test mode, then apply rules).
3. Enable **Authentication** — Phone and Email/Password providers.
4. Enable **App Check** with SafetyNet (Android) and DeviceCheck (iOS).
5. Register your Android app (`com.truecall.callguard`) and iOS app.
6. Download `google-services.json` → place in `android/app/`.
7. Download `GoogleService-Info.plist` → place in `ios/Runner/`.
8. Deploy Firestore indexes and rules as described in the deployment guide.

### Environment Configuration

Copy the example env file and fill in your values:

```bash
cp .env.example .env
```

| Variable                | Description                             | Required |
| ----------------------- | --------------------------------------- | -------- |
| `FIREBASE_API_KEY`      | Firebase Web API key                    | Yes      |
| `FIREBASE_PROJECT_ID`   | Firebase project ID                     | Yes      |
| `FIREBASE_APP_ID`       | Firebase app ID                         | Yes      |
| `API_BASE_URL`          | Cloud Functions base URL                | No       |
| `APP_VERSION`           | Current app version                     | Yes      |

---

## Build Instructions

### Android

```bash
# Debug APK
flutter build apk --debug

# Release APK (requires signing config in android/app/build.gradle)
flutter build apk --release

# Android App Bundle (recommended for Play Store)
flutter build appbundle --release
```

### iOS

```bash
# Debug
flutter build ios --debug

# Release (requires Apple Developer account and provisioning profiles)
flutter build ios --release

# Archive for App Store Connect
open ios/Runner.xcworkspace
# Product → Archive
```

### Web (Admin Panel)

```bash
flutter build web --release
```

---

## Running Tests

```bash
# Unit tests
flutter test

# With coverage
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html

# Integration tests
flutter test integration_test/
```

---

## Deployment

See [docs/DEPLOYMENT_GUIDE.md](docs/DEPLOYMENT_GUIDE.md) for the complete deployment workflow, including:

- Firestore & Storage rules deployment
- Cloud Functions deployment
- Remote Config setup
- Firebase Hosting for the Web admin panel
- CI/CD via GitHub Actions

---

## Contributing

1. Fork the repository.
2. Create a feature branch (`git checkout -b feat/amazing-feature`).
3. Commit your changes (`git commit -m 'Add amazing feature'`).
4. Push to the branch (`git push origin feat/amazing-feature`).
5. Open a Pull Request.

Please ensure your code passes all tests and lint checks:

```bash
dart format . --fix
flutter analyze
flutter test
```

---

## License

Distributed under the MIT License. See [LICENSE](LICENSE) for more information.
