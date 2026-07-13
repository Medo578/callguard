# CallGuard — Deployment Guide

## 1. Firebase Project Setup

### 1.1 Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com) and click **Create a project**.
2. Enter project name: `callguard`.
3. Disable Google Analytics (or enable if desired — not required).
4. Wait for provisioning to complete.

### 1.2 Enable Firebase Services

| Service              | How to Enable                                          |
| -------------------- | ------------------------------------------------------ |
| **Firestore**        | Build → Firestore Database → Create database           |
| **Authentication**   | Build → Authentication → Sign-in method → Phone + Email|
| **Storage**          | Build → Storage → Get started                          |
| **Functions**        | Build → Functions → Get started (pay-as-you-go plan)   |
| **App Check**        | Build → App Check → Enforce (SafetyNet, DeviceCheck)   |
| **Crashlytics**      | Build → Crashlytics → Enable                           |
| **Remote Config**    | Engage → Remote Config → Get started                   |
| **Analytics**        | Analytics → Dashboard                                  |

### 1.3 Register Apps

- **Android**: Package name `com.truecall.callguard`. Download `google-services.json`.
- **iOS**: Bundle ID `com.truecall.callguard`. Download `GoogleService-Info.plist`.
- **Web**: App nickname `CallGuard Admin`. Used for admin panel hosting.

---

## 2. Firestore Rules Deployment

### 2.1 Security Rules (`firestore.rules`)

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Helper functions
    function isAuthenticated() {
      return request.auth != null;
    }
    function isAdmin() {
      return isAuthenticated()
        && request.auth.token.role == 'admin';
    }
    function isOwner(userId) {
      return isAuthenticated()
        && request.auth.uid == userId;
    }

    // Users collection
    match /users/{userId} {
      allow read: if isAuthenticated();
      allow create: if isOwner(userId);
      allow update: if isOwner(userId);
      allow delete: if false;  // No user deletion via client

      // Block lists subcollection
      match /block_lists/{phoneNumber} {
        allow read: if isOwner(userId);
        allow write: if isOwner(userId);
      }
    }

    // Phone numbers collection (world-readable for caller ID)
    match /phone_numbers/{phoneNumber} {
      allow read: if true;  // No auth required for lookup
      allow write: if false; // Only via Cloud Function
    }

    // Reports collection
    match /reports/{reportId} {
      allow read: if isAuthenticated();
      allow create: if isAuthenticated()
        && request.resource.data.userId == request.auth.uid;
      allow update: if false;
      allow delete: if isAdmin();
    }

    // Business profiles
    match /business_profiles/{businessId} {
      allow read: if true;
      allow write: if isAdmin();
    }
  }
}
```

### 2.2 Deploy Rules

```bash
firebase deploy --only firestore:rules
```

---

## 3. Storage Rules Deployment

### 3.1 Storage Rules (`storage.rules`)

```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /{allPaths=**} {
      allow read: if true;
      allow write: if request.auth != null
        && request.resource.size < 5 * 1024 * 1024  // 5 MB
        && request.resource.contentType.matches('image/.*');
    }
  }
}
```

### 3.2 Deploy Rules

```bash
firebase deploy --only storage:rules
```

---

## 4. Cloud Functions Deployment

### 4.1 Prerequisites

```bash
cd functions
npm install
```

### 4.2 Available Functions

| Function                   | Trigger  | Description                           |
| -------------------------- | -------- | ------------------------------------- |
| `lookupPhoneNumber`        | Callable | Look up reputation and business info  |
| `submitReport`             | Callable | Submit a spam report                  |
| `claimBusinessProfile`     | Callable | Claim a business profile              |
| `verifyBusinessProfile`    | Callable | Admin-only verification               |
| `recalculateReputation`    | Firestore `onWrite` on `reports` | Recalculates phone number reputation |

### 4.3 Deploy Functions

```bash
firebase deploy --only functions
```

### 4.4 Environment Variables

Set function-scoped environment variables:

```bash
firebase functions:config:set app.version="1.0.0"
firebase functions:config:set app.max_reports_per_hour="50"
firebase functions:config:set app.max_lookups_per_minute="100"
```

---

## 5. Remote Config Setup

### 5.1 Default Parameters

| Parameter                        | Type   | Default    | Description                         |
| -------------------------------- | ------ | ---------- | ----------------------------------- |
| `enable_caller_id`               | Bool   | `true`     | Enable/disable caller ID feature    |
| `min_reputation_for_alert`       | Number | `0.5`      | Threshold for spam alert            |
| `cache_ttl_hours`                | Number | `24`       | Local cache TTL                     |
| `max_reports_per_day`            | Number | `50`       | Daily report limit per user         |
| `server_maintenance_mode`        | Bool   | `false`    | Kill switch for emergency           |
| `feature_show_business_profiles` | Bool   | `true`     | Show business profiles in results   |

### 5.2 Deploy Config

```bash
firebase deploy --only remoteconfig
```

---

## 6. App Check Setup

### 6.1 Android (Play Integrity)

1. In Firebase Console: **App Check → Apps → Android**.
2. Click **Enforce**.
3. Register your app's SHA-256 fingerprint (from Play Console or `keytool`).

### 6.2 iOS (DeviceCheck)

1. In Firebase Console: **App Check → Apps → iOS**.
2. Click **Enforce**.
3. Ensure your app has the DeviceCheck capability enabled in Xcode.

### 6.3 Web (reCAPTCHA v3)

1. In Firebase Console: **App Check → Apps → Web**.
2. Click **Enforce**.
3. Obtain a reCAPTCHA v3 site key.

---

## 7. Crashlytics Setup

### 7.1 Android

Already configured when `google-services.json` is in place. Verify:

```bash
flutter build apk --debug
# Check Firebase Console → Crashlytics for test crash
```

### 7.2 iOS

```bash
flutter build ios --debug
# Run on device and trigger a test crash
```

### 7.3 Enable Crash Free User Metrics

Crashlytics automatically tracks crash-free users. Set up alerts in Console:

**Crashlytics → Alerts → Create alert → Crash-free session rate < 99.5%**

---

## 8. Analytics Setup

Analytics is auto-collected when Firebase is initialised. Verify events in Console:

**Analytics → DebugView** (while running in debug mode).

Default events tracked:
- `app_open`, `screen_view`, `user_engagement`
- Custom events: `report_submitted`, `caller_id_lookup`, `number_blocked`

---

## 9. Flutter Web Admin Panel Deployment

### 9.1 Build

```bash
flutter build web --release
```

### 9.2 Firebase Hosting Setup

In `firebase.json`:

```json
{
  "hosting": {
    "public": "build/web",
    "ignore": ["firebase.json", "**/.*", "**/node_modules/**"],
    "rewrites": [
      {
        "source": "**",
        "destination": "/index.html"
      }
    ],
    "headers": [
      {
        "source": "**/*.@(js|css)",
        "headers": [
          {
            "key": "Cache-Control",
            "value": "public, max-age=31536000, immutable"
          }
        ]
      }
    ]
  }
}
```

### 9.3 Deploy

```bash
firebase deploy --only hosting
```

The admin panel is now available at `https://callguard.web.app`.

---

## 10. Environment Configuration

### 10.1 `.env.production`

```bash
FIREBASE_API_KEY=AIzaSy...your-key
FIREBASE_PROJECT_ID=callguard
FIREBASE_APP_ID=1:123456789:android:abc123
API_BASE_URL=https://us-central1-callguard.cloudfunctions.net
APP_VERSION=1.0.0
```

### 10.2 `.env.staging`

Same structure but pointing to a separate staging Firebase project.

---

## 11. CI/CD Pipeline

### 11.1 GitHub Actions Workflow (`.github/workflows/deploy.yml`)

```yaml
name: Deploy CallGuard

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.x'
          channel: 'stable'
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test --coverage

  deploy-firebase:
    needs: [test]
    if: github.ref == 'refs/heads/main'
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
      - run: flutter pub get
      - run: flutter build appbundle --release
      - uses: w9jds/firebase-action@v13
        with:
          args: deploy --only firestore,functions,hosting
        env:
          FIREBASE_TOKEN: ${{ secrets.FIREBASE_TOKEN }}

  deploy-play-store:
    needs: [test]
    if: github.ref == 'refs/heads/main'
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
      - run: flutter pub get
      - run: flutter build appbundle --release
      - uses: r0adkll/upload-google-play@v1
        with:
          serviceAccountJsonPlainText: ${{ secrets.PLAY_SERVICE_ACCOUNT }}
          packageName: com.truecall.callguard
          releaseFiles: build/app/outputs/bundle/release/app-release.aab
          track: production
          status: completed
```

### 11.2 Required Secrets

| Secret                    | Description                         |
| ------------------------- | ----------------------------------- |
| `FIREBASE_TOKEN`          | Firebase CI token (`firebase login:ci`) |
| `PLAY_SERVICE_ACCOUNT`    | Google Play service account JSON    |

---

## 12. Monitoring & Logging

### 12.1 Firebase Console

- **Crashlytics** — Monitor crash-free users, top crashes, breadcrumbs.
- **Performance** — Monitor app startup time, network latency, screen rendering.
- **Analytics** — Monitor user engagement, retention, funnel analysis.
- **Functions Logs** — `firebase functions:log` or Console → Functions → Logs.
- **Firestore Usage** — Console → Firestore → Usage tab (read/write/delete ops).

### 12.2 Alerts

Set up email/Slack alerts for:

- Crash-free session rate < 99.5%
- Firestore read/write quota > 80%
- Cloud Functions error rate > 1%
- Daily active users anomaly (+/- 50% deviation)

### 12.3 Custom Monitoring (Stackdriver)

Cloud Functions automatically export logs to Google Cloud Logging. Create custom metrics for:

- Reputation calculation latency
- Caller ID lookup latency (p95)
- Report submission success rate
