# CallGuard — Google Play Data Safety Section

This document contains the information required to complete the **Data Safety** section in Google Play Console. Use this as a reference when filling out the form.

---

## 1. Data Collection Overview

| Data Type             | Collected | Shared | Ephemeral | Required | Purpose                                                |
| --------------------- | --------- | ------ | --------- | -------- | ------------------------------------------------------ |
| Phone number          | Yes       | No     | No        | Yes      | Account creation, authentication, caller ID lookup     |
| Device ID / Ad ID     | Yes       | No     | No        | No       | Firebase Analytics, Crashlytics                        |
| Crash logs            | Yes       | No     | No        | Yes      | Firebase Crashlytics — bug fixing                      |
| Diagnostics           | Yes       | No     | No        | No       | Firebase Performance — performance monitoring          |
| App interactions      | Yes       | No     | No        | No       | Firebase Analytics — product improvement               |
| Phone numbers reported | Yes      | No*    | No        | Yes      | Community reputation database                          |

*Phone numbers reported are visible in aggregate form to other users (see Section 4).

---

## 2. Data Collection Details

### 2.1 Phone Number (Personal Identifier)

- **Collected:** Yes
- **Shared with third parties:** No
- **Ephemeral:** No (stored until account deletion)
- **Required:** Yes (core functionality)
- **Why collected:**
  - Account creation via phone OTP authentication (Firebase Auth).
  - Caller ID lookup — your number is checked against the database.
  - Syncing block lists across devices.
- **User control:**
  - Phone number cannot be changed without creating a new account.
  - Account deletion removes the phone number from our systems.

### 2.2 Reports (Submitted Phone Numbers + Report Type + Optional Description)

- **Collected:** Yes
- **Shared with third parties:** No (aggregated results visible to other users)
- **Ephemeral:** No (stored indefinitely for community reputation)
- **Required:** Yes (for app functionality — user-initiated action)
- **Why collected:**
  - To build and maintain the community reputation database.
  - To calculate phone number reputation scores.
  - To warn other users about spam/scam numbers.
- **User control:**
  - Users choose which numbers to report. Reporting is optional.
  - Reports can be deleted upon account deletion (anonymised).

### 2.3 Device / Advertising ID

- **Collected:** Yes
- **Shared with third parties:** No
- **Ephemeral:** No (stored in analytics)
- **Required:** No
- **Why collected:**
  - Firebase Analytics uses instance IDs to track unique users without personal identification.
  - Crashlytics uses device IDs to group crashes by device type.
- **User control:**
  - Users can reset their Advertising ID in device settings.
  - Analytics opt-out available in app settings (future update).

### 2.4 Crash Logs

- **Collected:** Yes
- **Shared with third parties:** No
- **Ephemeral:** No (retained for 90 days)
- **Required:** Yes (for crash reporting)
- **Why collected:**
  - Firebase Crashlytics collects crash logs to help us identify and fix bugs.
  - Data includes stack traces, device state, and app version.
- **User control:**
  - Crashlytics can be disabled via app settings (future update).

### 2.5 Diagnostics / Performance Data

- **Collected:** Yes
- **Shared with third parties:** No
- **Ephemeral:** No (aggregated)
- **Required:** No
- **Purpose:**
  - Firebase Performance Monitoring collects app startup time, network latency, and screen rendering performance.
  - Used to identify performance regressions.
- **User control:**
  - Performance monitoring can be disabled via app settings.

### 2.6 App Interactions / Analytics

- **Collected:** Yes
- **Shared with third parties:** No
- **Ephemeral:** No (retained 26 months)
- **Required:** No
- **Why collected:**
  - Firebase Analytics collects screen views, button taps, and feature usage.
  - Used to understand how users interact with the App and prioritise improvements.
- **User control:**
  - Analytics opt-out available in app settings.
  - Firebase Analytics data retention can be set to as low as 2 months.

---

## 3. Data Sharing

### 3.1 Shared With Other Users

The following data is **visible in aggregate form** to other users:

| Data                      | Visibility                                                  |
| ------------------------- | ----------------------------------------------------------- |
| Phone number reputation   | Visible when any user looks up that number                  |
| Report type (spam/scam)   | Visible in aggregate (e.g., "15 users reported this")       |
| Tags                      | Visible in aggregate (e.g., "Common tags: scam, robocall")  |
| Business profile          | Visible to all users (name, category, website)              |

The following is **never shared** with other users:

- Reporter's identity (name, phone number, UID)
- Individual report descriptions (only aggregated statistics)
- User block lists
- Account information

### 3.2 Shared With Service Providers

| Provider       | Data               | Purpose                         |
| -------------- | ------------------ | ------------------------------- |
| Google Firebase| Phone number, device info, crash logs, analytics | Auth, DB, hosting, analytics, crash reporting |
| Google Cloud   | Reports, phone numbers | Cloud Functions serverless compute |

All service providers operate under data processing agreements that prohibit them from using data for their own purposes.

### 3.3 Data Sale

**We do not sell your personal information.** We do not share personal information for cross-context behavioural advertising.

---

## 4. Security Practices

### 4.1 Data Encryption

- **In transit:** All data transmitted between the App and Firebase/Google Cloud is encrypted using TLS 1.3.
- **At rest:** Firestore and Cloud Storage data is encrypted at rest using AES-256 by Google's infrastructure.

### 4.2 Authentication & Access Control

- All API endpoints (Cloud Functions) require Firebase Authentication and App Check tokens.
- Firestore Security Rules enforce per-user data access (users can only read/write their own data).
- Admin functions require verified custom claims (`role: admin`).

### 4.3 App Integrity

- Firebase App Check (Play Integrity on Android) ensures only genuine, unmodified versions of the App can access Firebase services.
- Apps that are tampered with, sideloaded, or running on rooted devices are blocked.

### 4.4 Third-Party SDKs

| SDK                        | Purpose                       | Data Access                     |
| -------------------------- | ----------------------------- | ------------------------------- |
| Firebase Auth              | User authentication           | Phone number, OTP               |
| Cloud Firestore            | Database                      | All app data                    |
| Firebase Cloud Functions   | Serverless backend            | Reports, profiles               |
| Firebase Crashlytics       | Crash reporting               | Crash logs, device info         |
| Firebase Analytics         | Usage analytics               | App interactions, device info   |
| Firebase Performance       | Performance monitoring        | App startup, network latency    |
| Firebase App Check         | App integrity                 | Device attestation token        |
| Firebase Cloud Messaging   | Push notifications            | Device token (optional)         |

---

## 5. Data Deletion Policy

### 5.1 User-Initiated Deletion

Users can delete their data in two ways:

**Method 1: In-App Deletion**
- Navigate to Settings → Delete Account.
- Confirm deletion.
- All personal data is deleted immediately.

**Method 2: Email Request**
- Send a request to privacy@callguard.app from the email address associated with your account.
- We will process the deletion within 30 days.

### 5.2 What Gets Deleted

| Data                 | Deleted? | Notes                                                       |
| -------------------- | -------- | ----------------------------------------------------------- |
| Account (Auth)       | Yes      | Firebase Auth account removed                               |
| Phone number (user)  | Yes      | Removed from Firestore `users` collection                   |
| Block list           | Yes      | Entire block list subcollection deleted                     |
| Reports              | Partial  | `userId` field removed (anonymised); report data retained   |
| Analytics data       | Partial  | Individual events deleted after retention period (26 months) |

### 5.3 What Remains After Deletion

After account deletion, the following data remains in the system:

- **Anonymised reports** — The phone number, type, and timestamp remain to preserve the community reputation database. The `userId` field linking the report to your account is deleted.
- **Aggregated analytics** — Firebase Analytics retains aggregate counts but removes individual event linkage after the retention period.

### 5.4 Deletion Timeline

| Action                   | Timeline                |
| ------------------------ | ----------------------- |
| In-app deletion          | Immediate               |
| Email request processing | Within 30 business days |
| Analytics purging        | Up to 26 months (Firebase default) |
| Crash log purging        | 90 days                 |

---

## 6. Google Play Data Safety Form Answers

When completing the Google Play Console Data Safety form, use these answers:

### Category: App Functionality

| Question                                      | Answer                              |
| --------------------------------------------- | ----------------------------------- |
| Is data collected or shared?                  | Yes                                 |
| Data type: Personal info — Phone number       | Collected, not shared, not ephemeral|
| Why collected: App functionality, account mgmt| Required                            |
| Data type: Personal info — User IDs           | Collected (Firebase Auth UID)       |
| Why collected: App functionality              | Required                            |

### Category: Analytics

| Question                                      | Answer                              |
| --------------------------------------------- | ----------------------------------- |
| Is data collected or shared?                  | Yes                                 |
| Data type: Device or other IDs                | Collected, not shared, not ephemeral|
| Why collected: Analytics, Fraud prevention    | Optional                            |
| Data type: App interactions                   | Collected, not shared, not ephemeral|
| Why collected: Analytics                      | Optional                            |

### Category: Crash Reporting

| Question                                      | Answer                              |
| --------------------------------------------- | ----------------------------------- |
| Is data collected or shared?                  | Yes                                 |
| Data type: Crash logs                         | Collected, not shared               |
| Why collected: Crash reporting                | Required                            |
| Data type: Diagnostics                        | Collected, not shared               |
| Why collected: Crash reporting                | Optional                            |

---

## 7. Contact

For questions about data safety or to exercise your data rights:

- **Email:** privacy@callguard.app
- **Mailing Address:** CallGuard Privacy Team, 100 Innovation Drive, San Francisco, CA 94105, United States
