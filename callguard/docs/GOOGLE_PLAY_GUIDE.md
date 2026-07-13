# CallGuard — Google Play Release Guide

## 1. Pre-Launch Checklist

### 1.1 Development

- [ ] App compiles without errors: `flutter build appbundle --release`
- [ ] All `flutter analyze` warnings resolved
- [ ] All unit tests pass: `flutter test`
- [ ] Integration tests pass on real device (Android 12+)
- [ ] ProGuard / R8 rules configured in `android/app/proguard-rules.pro`
- [ ] App version and build number incremented in `pubspec.yaml`
- [ ] Debug logs removed (no `print()`, no `debugPrint()`)

### 1.2 Firebase

- [ ] Firestore Security Rules deployed
- [ ] Storage Rules deployed
- [ ] Cloud Functions deployed
- [ ] App Check enforced (Play Integrity for Android)
- [ ] Crashlytics enabled and verified with test crash
- [ ] Remote Config published with default values
- [ ] Firebase project set to **Blaze (pay-as-you-go)** plan

### 1.3 Android-Specific

- [ ] App signed with upload key (see Section 6)
- [ ] `android/app/build.gradle` — `minSdkVersion 23`, `targetSdkVersion 34`
- [ ] `android/app/src/main/AndroidManifest.xml` — permissions declared (see Section 4)
- [ ] `android/app/src/main/AndroidManifest.xml` — `android:requestLegacyExternalStorage="false"`
- [ ] `android/app/src/main/res/` — app icon in all densities (mipmap-*)
- [ ] `android/app/src/main/res/` — adaptive icon configured
- [ ] Notification channel created for call alerts (see code)
- [ ] `POST_NOTIFICATIONS` permission handling for Android 13+

### 1.4 Legal & Compliance

- [ ] Privacy Policy hosted and linked in app (Google Play Console → Store listing)
- [ ] Terms of Service hosted and linked in app
- [ ] Data Safety section completed in Google Play Console
- [ ] App content rating questionnaire completed
- [ ] All third-party SDKs listed in Data Safety section

---

## 2. Store Listing Preparation

### 2.1 Title & Subtitle

| Field       | Value                                                    |
| ----------- | -------------------------------------------------------- |
| **Title**   | CallGuard — Caller ID & Spam Blocker                      |
| **Subtitle**| Identify unknown callers and block spam in real time      |

### 2.2 Short Description (80 chars)

> Identify spam calls and block telemarketers with community-powered caller ID.

### 2.3 Full Description

```
CallGuard is a community-powered caller identification and spam blocking app.

Identify Unknown Callers
See who's calling before you pick up. CallGuard identifies unknown numbers using our community-driven database of millions of reported numbers.

Block Spam & Scam Calls
Report spam, telemarketer, scam, and robocall numbers. When enough people report the same number, it's automatically flagged for everyone.

Community-Powered Protection
Every report makes the community safer. Your reports help protect others from spam and scam callers.

Reverse Phone Lookup
Search any number to see its reputation score, community tags, and user reports.

Business Directory
Verified business profiles show you the name, category, and website of legitimate callers.

Features:
• Real-time caller identification
• One-tap spam reporting
• Community reputation scores
• Personal block list synced across devices
• Reverse phone lookup
• Business profile directory
• Offline support for cached lookups
• Privacy-focused — no contact upload

How It Works:
1. When you receive a call from an unknown number, CallGuard checks our community database.
2. If the number has been reported, you'll see its reputation score and category.
3. You can instantly report spam numbers to help protect others.
4. Build your personal block list to automatically silence unwanted callers.

CallGuard requires the following permissions:
- Phone (read phone state) — to identify incoming calls
- Notifications — to alert you about spam calls

Download CallGuard today and join the community fighting phone spam.
```

### 2.4 Graphic Assets

| Asset                | Dimensions  | Notes                                  |
| -------------------- | ----------- | -------------------------------------- |
| Feature Graphic      | 1024×500    | Show app UI on phone with shield/check |
| Screenshot 1         | Min 1080×1920 | Caller ID screen with spam warning    |
| Screenshot 2         | Min 1080×1920 | Report submission screen               |
| Screenshot 3         | Min 1080×1920 | Reverse phone lookup result            |
| Screenshot 4         | Min 1080×1920 | Block list management screen           |
| Screenshot 5         | Min 1080×1920 | Business profile example               |
| Promo Video          | 1920×1080  | Optional 30s demo video               |
| TV Banner            | 1280×720   | Optional                               |
| Icon (high-res)      | 512×512     | 32-bit PNG with no transparency border |
| Icon (adaptive)      | 432×432     | Foreground; background: 108×108        |

### 2.5 Categorisation

| Field          | Value                        |
| -------------- | ---------------------------- |
| **Category**   | Communication                |
| **Tags**       | Caller ID, Spam Blocker, Call Blocking, Phone Number Lookup |
| **Price**      | Free                         |
| **Contains Ads** | No                        |

---

## 3. Privacy Policy Requirements

- Must be hosted on a publicly accessible URL (e.g., `https://callguard.web.app/privacy-policy`).
- Must be linked in the Google Play Console **Store listing → Privacy Policy** field.
- Must be linked inside the app (e.g., Settings → Privacy Policy).
- Must cover all data collection described in the Data Safety section.
- Must include a method for users to request data deletion.

See [PRIVACY_POLICY.md](PRIVACY_POLICY.md) for the full template.

---

## 4. Data Safety Section

Google Play requires developers to complete the Data Safety form. Use the following table for reference:

| Category                  | Data Collected  | Shared? | Required? | Purpose                                    |
| ------------------------- | --------------- | ------- | --------- | ------------------------------------------ |
| Phone number              | Yes             | No      | Yes       | App functionality, account setup           |
| Call logs / SMS           | No              | N/A     | N/A       | Not collected                              |
| Contacts                  | No              | N/A     | N/A       | Not collected                              |
| Photos / Media / Files    | No              | N/A     | N/A       | Not collected                              |
| Device ID / Advertising ID| Yes (analytics) | No      | No        | Analytics, crash reporting                 |
| Crash logs                | Yes             | No      | Yes       | Crashlytics                                |
| Diagnostics               | Yes             | No      | Yes       | Performance monitoring                     |
| App interactions           | Yes (analytics) | No      | No        | Firebase Analytics                         |

For the complete Data Safety document, see [DATA_SAFETY.md](DATA_SAFETY.md).

---

## 5. Permission Rationale

### Declared Permissions

| Permission                      | Purpose                                         | Required? |
| ------------------------------- | ----------------------------------------------- | --------- |
| `READ_PHONE_STATE`              | Detect incoming phone calls for caller ID       | Yes       |
| `CALL_PHONE`                    | NOT used — blocked in manifest                  | No        |
| `POST_NOTIFICATIONS`            | Show spam alert notifications                   | Yes       |
| `INTERNET`                      | Required for Firebase SDK and network requests  | Yes       |
| `ACCESS_NETWORK_STATE`          | Check connectivity for offline support          | Yes       |
| `VIBRATE`                       | Vibrate on spam call alert                      | No        |

### Justifications for Sensitive Permissions

- **`READ_PHONE_STATE`**: Used solely to listen for incoming call events so CallGuard can perform a caller ID lookup. No call logs are read, stored, or transmitted. This permission is declared with `android:maxSdkVersion="32"` on Android 13+ where `READ_PHONE_STATE` is restricted; on those versions, incoming call detection falls back to the `PhoneNumberBlockingService` API.

---

## 6. Content Rating

Complete the Google Play Content Rating questionnaire at:

**Google Play Console → Your app → Store presence → Content rating**

Answers for CallGuard:

| Question                                           | Answer       |
| -------------------------------------------------- | ------------ |
| Does your app contain user-generated content?      | Yes (reports)|
| Does your app allow communication between users?   | No           |
| Does your app share location?                      | No           |
| Does your app contain references to sexual content?| No           |
| Does your app depict violence?                     | No           |
| Does your app contain alcohol, tobacco, or drugs?  | No           |
| Does your app contain gambling?                    | No           |
| Does your app contain profanity or crude humor?    | No           |

Expected rating: **Everyone** (or **Everyone 10+** depending on review).

---

## 7. Target API Level Requirements

### Current Requirements (2026)

- **Target SDK**: Level 34 (Android 14)
- **Min SDK**: Level 23 (Android 6.0)
- **Compile SDK**: Level 34

### Configuration in `android/app/build.gradle`:

```gradle
android {
    compileSdkVersion 34

    defaultConfig {
        applicationId "com.truecall.callguard"
        minSdkVersion 23
        targetSdkVersion 34
        versionCode flutterVersionCode.toInteger()
        versionName flutterVersionName
    }

    compileOptions {
        sourceCompatibility JavaVersion.VERSION_17
        targetCompatibility JavaVersion.VERSION_17
    }
}
```

---

## 8. App Signing

### 8.1 Google Play App Signing

Google Play manages the release key. You upload an **upload key** and Google signs with the release key.

1. In Play Console: **Setup → App integrity → App signing**.
2. Opt into **Google Play App Signing**.
3. Generate upload key:

```bash
keytool -genkey -v -keystore callguard-upload.keystore \
  -alias upload -keyalg RSA -keysize 2048 -validity 10000
```

4. Export upload key certificate for Play Console:

```bash
keytool -export -rfc -keystore callguard-upload.keystore \
  -alias upload -file upload_certificate.pem
```

5. Upload `upload_certificate.pem` in Play Console.
6. Configure signing in `android/app/build.gradle`:

```gradle
def keystoreProperties = new Properties()
def keystorePropertiesFile = rootProject.file('key.properties')
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(new FileInputStream(keystorePropertiesFile))
}

android {
    signingConfigs {
        release {
            keyAlias keystoreProperties['keyAlias']
            keyPassword keystoreProperties['keyPassword']
            storeFile keystoreProperties['storeFile']
            storePassword keystoreProperties['storePassword']
        }
    }
    buildTypes {
        release {
            signingConfig signingConfigs.release
        }
    }
}
```

7. Create `key.properties` (do NOT commit to VCS):

```properties
storeFile=../callguard-upload.keystore
keyAlias=upload
keyPassword=your-key-password
storePassword=your-store-password
```

### 8.2 Keep Upload Key Safe

- Store a backup of the keystore in a secure location (password manager / encrypted drive).
- If the upload key is lost, you can generate a new one via Play Console (may take days).

---

## 9. Release Management

### 9.1 Release Tracks

| Track      | Purpose                          | Availability       |
| ---------- | -------------------------------- | ------------------ |
| **Internal Testing** | Quick QA testing (up to 100 users) | Add testers by email |
| **Closed Alpha**    | Early feature validation          | Invite-only link   |
| **Closed Beta**     | Broader testing before production | Open via join link |
| **Open Beta**       | Public beta in Play Store         | Available to all   |
| **Production**      | Public release                    | Worldwide          |

### 9.2 Release Process

```
1. Build AAB: flutter build appbundle --release
2. Sign app (Google Play App Signing handles this).
3. Upload to Internal Testing track.
4. Test with internal testers for 24–48 hours.
5. Promote to Closed Alpha → Closed Beta → Open Beta → Production.
   (Minimum 24 hours at each stage recommended.)
6. For Production: Roll out gradually (5% → 25% → 50% → 100%).
7. Monitor crash rates and user reviews for 48 hours.
```

### 9.3 Versioning

Format: `versionName` (semantic) + `versionCode` (incrementing integer).

```yaml
# pubspec.yaml
version: 1.0.0+1
```

Rules:
- `versionCode` must increase for every release (even for beta/alpha).
- `versionName` follows semantic versioning: `MAJOR.MINOR.PATCH`.
- Pre-release suffix in version name is optional (e.g., `1.0.0-beta.1`).

---

## 10. Post-Launch Monitoring

### 10.1 First 48 Hours

- [ ] Monitor Crashlytics — crash-free rate must stay above 99.5%.
- [ ] Monitor ANR rate (Android Vitals).
- [ ] Review user reviews daily and respond within 24 hours.
- [ ] Check Firestore usage to ensure no unexpected cost spikes.
- [ ] Check Cloud Functions error rates.

### 10.2 Ongoing

- [ ] Track DAU/MAU in Analytics.
- [ ] Monitor report submission volume.
- [ ] Track spam detection accuracy (user feedback).
- [ ] Review crash reports weekly.
- [ ] Update Remote Config values as needed.

---

## 11. Compliance Checklist

- [ ] Privacy Policy linked in Play Console and in-app
- [ ] Terms of Service linked in-app
- [ ] Data Safety form completed
- [ ] Content rating questionnaire completed
- [ ] All permissions have user-facing justifications
- [ ] `READ_PHONE_STATE` restricted to pre-Android 13 via `maxSdkVersion`
- [ ] App targets API Level 34
- [ ] App uses Google Play App Signing
- [ ] App is free with no in-app purchases (if applicable)
- [ ] No deceptive or misleading disclosures
- [ ] Users can request account/data deletion
- [ ] Firebase Analytics — opt-out mechanism provided
- [ ] GDPR / CCPA — user data export mechanism provided
