# Privacy Policy

**Effective Date:** July 13, 2026

**CallGuard** ("we", "our", or "us") operates the CallGuard mobile application (the "App") and related services. This Privacy Policy explains how we collect, use, disclose, and safeguard your information when you use our App.

Please read this policy carefully. By using the App, you consent to the practices described in this policy. If you do not agree with any part of this policy, please discontinue use of the App immediately.

---

## 1. Information We Collect

### 1.1 Information You Provide

| Data                  | When Collected                                          | Purpose                                    |
| --------------------- | ------------------------------------------------------- | ------------------------------------------ |
| **Phone Number**      | During account registration (phone OTP verification)    | To create your account and identify you    |
| **Spam Reports**      | When you report a phone number                          | To build community reputation database     |
| **Feedback / Description** | Optional field when submitting a report            | To improve spam detection accuracy         |
| **Block List**        | When you block a number                                 | To sync your block preferences across devices |
| **Email**             | Optional — if you register via email (admin users only) | For admin account access                   |

### 1.2 Information Collected Automatically

| Data                  | How Collected                                            | Purpose                                    |
| --------------------- | -------------------------------------------------------- | ------------------------------------------ |
| **Device Model & OS** | Firebase Crashlytics & Analytics                         | Crash reporting, performance monitoring    |
| **App Version**       | Firebase Analytics                                       | Feature usage tracking, update planning    |
| **App Interactions**  | Firebase Analytics                                       | Product improvement                        |
| **Crash Logs**        | Firebase Crashlytics                                     | Bug fixing                                 |
| **Device Language/Region** | Firebase Analytics                                  | Localisation                                |

### 1.3 Information We Do NOT Collect

- **Contacts** — We do not access, read, upload, or store your device contacts.
- **Call Logs** — We do not read or store your call history.
- **SMS Messages** — We do not read or store your text messages.
- **Location** — We do not collect GPS or network location data.
- **Photos / Media** — We do not access your photos, videos, or media files.
- **Biometric Data** — We do not collect fingerprints, face data, or other biometrics.

---

## 2. How We Use Your Information

We use the information we collect for the following purposes:

- **Service Operation** — To identify incoming calls, display caller reputation, and manage block lists.
- **Community Protection** — To aggregate spam reports and calculate phone number reputation scores.
- **Account Management** — To authenticate your account and sync preferences across devices.
- **Improvement** — To analyse usage patterns, fix bugs, and improve the App's performance and accuracy.
- **Communication** — To send critical service notifications (e.g., privacy policy changes, security alerts). We do not send marketing or promotional communications.

---

## 3. How We Share Your Information

### 3.1 With Other Users

- **Phone Numbers You Report** — When you report a phone number, the number and report type are visible in aggregate form to other users performing a lookup on that same number. Your identity (name, phone number, UID) is **never** revealed to other users.

### 3.2 With Service Providers

We share data with third-party service providers who help us operate the App:

| Provider             | Data Shared                  | Purpose                  |
| -------------------- | ---------------------------- | ------------------------ |
| **Google Firebase**  | Phone number, device info, crash logs, analytics | Authentication, database, hosting, analytics, crash reporting |
| **Google Cloud Platform** | Phone number, reports     | Cloud Functions execution|

All service providers are contractually bound to protect your data and use it only for the purposes we specify.

### 3.3 Legal Requirements

We may disclose your information if required to do so by law or in response to valid legal requests by public authorities (e.g., a court order or government agency).

### 3.4 Business Transfers

If CallGuard is involved in a merger, acquisition, or sale of assets, your information may be transferred as part of that transaction. We will notify you before your data is transferred and becomes subject to a different privacy policy.

### 3.5 We Do NOT Sell Your Data

We do not sell, rent, or trade your personal information to third parties for their own commercial purposes. This includes phone numbers, reports, device data, and analytics data.

---

## 4. Your Control Over Your Data

### 4.1 Access & Export

You can request a copy of your personal data (including your reports and block list) by contacting us at the email address below. We will respond within 30 days.

### 4.2 Correction

You can update your display name and email (if provided) within the App's Settings screen.

### 4.3 Deletion

You may request deletion of your account and associated data:

- **In-App**: Settings → Delete Account (available in a future update).
- **By Email**: Send a deletion request to the contact email below.

Upon deletion:
- Your account and authentication credentials are removed.
- Your reports remain in the database but are **anonymised** (the `userId` field is removed). This preserves the community reputation system while removing your identity.
- Your block list is deleted.
- Firebase Analytics data is retained in aggregate form only (individual events are anonymised after 26 months).

### 4.4 Opt-Out of Analytics

You can disable analytics collection:

- **Android**: Settings → Privacy → Analytics → Disable.
- **iOS**: Settings → Privacy & Security → Analytics & Improvements → Disable.

Alternatively, use the **Limit Ad Tracking** / **Opt Out of Personalised Advertising** setting on your device.

---

## 5. Data Retention

| Data Type              | Retention Period                                          |
| ---------------------- | --------------------------------------------------------- |
| Account Information    | Until account deletion or 12 months of inactivity         |
| Spam Reports           | Indefinitely (anonymised after account deletion)          |
| Block Lists            | Until account deletion or user removes the entry          |
| Analytics Events       | 26 months (Firebase default)                              |
| Crash Logs             | 90 days (Firebase default)                                |
| Cloud Functions Logs   | 30 days (Cloud Logging default)                           |

---

## 6. Security Measures

We implement appropriate technical and organisational measures to protect your personal information:

- **Encryption at Rest** — All data stored in Firestore is encrypted using AES-256 by Google's infrastructure.
- **Encryption in Transit** — All network communication (Firebase SDK, Cloud Functions) uses TLS 1.3.
- **Access Controls** — Firestore Security Rules enforce strict per-user data access; Cloud Functions verify authentication and App Check tokens before processing.
- **App Check** — Only genuine, unmodified versions of CallGuard can access Firebase services.
- **Authentication** — Phone OTP verification ensures that accounts are tied to real phone numbers.
- **Regular Audits** — Security rules and function code are reviewed as part of the deployment process.

---

## 7. Children's Privacy

CallGuard is not intended for children under the age of **13** (or **16** in the European Union). We do not knowingly collect personal information from children. If you believe a child has provided us with personal data, please contact us, and we will take steps to delete that information promptly.

---

## 8. International Users

Your information may be transferred to and processed on servers located in the **United States** (Google Cloud Platform's `us-central1` region) and other locations where Google operates. By using the App, you consent to this transfer.

### 8.1 GDPR (European Economic Area)

If you are located in the EEA, you have the following additional rights:

- **Right to Access** — Obtain confirmation of whether we process your data and a copy of that data.
- **Right to Rectification** — Request correction of inaccurate data.
- **Right to Erasure** — Request deletion of your data ("right to be forgotten").
- **Right to Restrict Processing** — Limit how we use your data.
- **Right to Data Portability** — Receive your data in a structured, commonly used format.
- **Right to Object** — Object to processing based on legitimate interests.

To exercise any of these rights, contact us at the email below.

### 8.2 CCPA (California)

California residents have the right to:

- Request disclosure of the categories and specific pieces of personal information we collect.
- Request deletion of their personal information.
- Opt out of the sale of their personal information (we do not sell data).
- Not be discriminated against for exercising these rights.

To exercise a CCPA right, contact us at the email below.

---

## 9. Changes to This Privacy Policy

We may update this Privacy Policy from time to time. When we do, we will:

- Update the "Effective Date" at the top of this page.
- Notify you via the App (a prompt on the next launch).
- Notify you via email (if you have provided an email address), for material changes.

We encourage you to review this policy periodically.

---

## 10. Contact Information

If you have any questions, concerns, or requests regarding this Privacy Policy, please contact us:

- **Email:** privacy@callguard.app
- **Mailing Address:** CallGuard Privacy Team, 100 Innovation Drive, San Francisco, CA 94105, United States

We will respond to all inquiries within 30 business days.

---

## 11. Third-Party Links

The App may contain links to third-party websites (e.g., business profile website URLs). We are not responsible for the privacy practices of those third parties. We encourage you to review their privacy policies before providing them with personal information.

---

**By using CallGuard, you acknowledge that you have read and understood this Privacy Policy.**
