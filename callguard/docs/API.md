# CallGuard — API Documentation

CallGuard does not expose a public REST API. All client-server communication happens through:

1. **Firebase SDK** — Direct Firestore reads/writes from the Flutter app (with Security Rules enforcement).
2. **Firebase Cloud Functions (Callable)** — Server-side logic for operations that require transactional guarantees, admin privileges, or complex computation.

---

## 1. Firebase Firestore Collections

### `users`

| Field          | Type                | Description                           |
| -------------- | ------------------- | ------------------------------------- |
| `userId`       | `string (doc id)`   | Firebase Auth UID                     |
| `phoneNumber`  | `string`            | Verified phone number                 |
| `displayName`  | `string?`           | Optional display name                 |
| `email`        | `string?`           | Email (admin users only)              |
| `role`         | `string`            | `user` or `admin`                     |
| `isBlocked`    | `boolean`           | Whether the user is blocked            |
| `createdAt`    | `timestamp`         | Account creation time                  |
| `lastLoginAt`  | `timestamp`         | Last login time                        |
| `deviceTokens` | `array<string>`     | FCM device tokens for push            |

### `phone_numbers`

| Field           | Type                | Description                            |
| --------------- | ------------------- | -------------------------------------- |
| `phoneNumber`   | `string (doc id)`   | E.164 formatted phone number           |
| `reputation`    | `number`            | Weighted reputation score (0.0 – 1.0) |
| `category`      | `string`            | `safe`, `low_risk`, `suspicious`, `high_risk` |
| `totalReports`  | `number`            | Total number of reports                |
| `lastReportedAt`| `timestamp`         | Time of most recent report             |
| `tags`          | `array<string>`     | Aggregated tags from reports           |
| `spamCount`     | `number`            | Count of spam reports                  |
| `scamCount`     | `number`            | Count of scam reports                  |
| `telemarketerCount` | `number`        | Count of telemarketer reports          |
| `robocallCount` | `number`            | Count of robocall reports              |
| `createdAt`     | `timestamp`         | First time this number was reported    |
| `updatedAt`     | `timestamp`         | Last time record was updated           |

### `reports`

| Field          | Type                | Description                            |
| -------------- | ------------------- | -------------------------------------- |
| `reportId`     | `string (doc id)`   | Auto-generated UUID                    |
| `userId`       | `string`            | Reporter's Firebase Auth UID            |
| `phoneNumber`  | `string`            | Reported phone number (E.164)          |
| `type`         | `string`            | `spam`, `scam`, `telemarketer`, `robocall`, `safe` |
| `description`  | `string?`           | Optional free-text description         |
| `callTimestamp`| `timestamp?`        | When the call occurred                  |
| `createdAt`    | `timestamp`         | Report submission time                  |
| `source`       | `string`            | `manual`, `auto_detect`                |

### `business_profiles`

| Field          | Type                | Description                            |
| -------------- | ------------------- | -------------------------------------- |
| `businessId`   | `string (doc id)`   | Auto-generated UUID                    |
| `phoneNumber`  | `string`            | Business phone number (E.164)          |
| `businessName` | `string`            | Legal business name                    |
| `category`     | `string`            | e.g. `Restaurant`, `Bank`, `Hospital`  |
| `address`      | `string?`           | Physical address                       |
| `website`      | `string?`           | Official website URL                   |
| `email`        | `string?`           | Business email                         |
| `verified`     | `boolean`           | Whether identity is verified           |
| `verifiedBy`   | `string?`           | Admin UID who verified                  |
| `createdAt`    | `timestamp`         | Profile creation time                  |
| `updatedAt`    | `timestamp`         | Last modification time                 |

### `block_lists` (subcollection under `users/{userId}/`)

| Field          | Type                | Description                            |
| -------------- | ------------------- | -------------------------------------- |
| `phoneNumber`  | `string (doc id)`   | Blocked phone number (E.164)           |
| `createdAt`    | `timestamp`         | When the number was blocked            |
| `notes`        | `string?`           | Optional user note                     |

---

## 2. Cloud Functions (Callable)

### `lookupPhoneNumber`

Looks up a phone number's reputation and business profile.

**Request:**

```json
{
  "phoneNumber": "+14155552671"
}
```

**Response:**

```json
{
  "success": true,
  "data": {
    "phoneNumber": "+14155552671",
    "reputation": 0.78,
    "category": "high_risk",
    "totalReports": 142,
    "tags": ["scam", "robocall"],
    "businessProfile": null
  }
}
```

**Errors:**

| Code  | Message                        | Condition                         |
| ----- | ------------------------------ | --------------------------------- |
| 400   | `INVALID_PHONE_NUMBER`         | Not a valid E.164 format          |
| 404   | `NUMBER_NOT_FOUND`             | No reports or business profile    |
| 429   | `RATE_LIMIT_EXCEEDED`          | Too many requests (see rate limit)|

---

### `submitReport`

Submits a spam report for a phone number.

**Request:**

```json
{
  "phoneNumber": "+14155552671",
  "type": "scam",
  "description": "Caller claimed to be from IRS",
  "callTimestamp": "2026-07-12T14:30:00Z"
}
```

**Response:**

```json
{
  "success": true,
  "data": {
    "reportId": "abc123",
    "reputation": 0.78
  }
}
```

**Errors:**

| Code  | Message                        | Condition                         |
| ----- | ------------------------------ | --------------------------------- |
| 400   | `INVALID_PHONE_NUMBER`         | Not a valid E.164 format          |
| 400   | `INVALID_REPORT_TYPE`          | `type` not in allowed enum        |
| 400   | `DUPLICATE_REPORT`             | Same user reported same number in 24h |
| 429   | `RATE_LIMIT_EXCEEDED`          | Too many reports (limit: 50/hour)|

---

### `claimBusinessProfile`

Allows a verified business to claim or update their profile.

**Request:**

```json
{
  "phoneNumber": "+14155552671",
  "businessName": "Acme Corp",
  "category": "Business Services",
  "address": "123 Main St, Springfield, IL",
  "website": "https://acme.example.com",
  "email": "contact@acme.example.com"
}
```

**Response:**

```json
{
  "success": true,
  "data": {
    "businessId": "biz_789",
    "verified": false
  }
}
```

**Errors:**

| Code  | Message                        | Condition                         |
| ----- | ------------------------------ | --------------------------------- |
| 401   | `UNAUTHENTICATED`              | User not logged in                |
| 403   | `FORBIDDEN`                    | User role is not `admin`          |
| 409   | `PROFILE_EXISTS`               | Business profile already exists   |

---

### `verifyBusinessProfile`

Admin-only. Verifies a claimed business profile.

**Request:**

```json
{
  "businessId": "biz_789"
}
```

**Response:**

```json
{
  "success": true,
  "data": {
    "businessId": "biz_789",
    "verified": true
  }
}
```

**Errors:**

| Code  | Message                        | Condition                         |
| ----- | ------------------------------ | --------------------------------- |
| 401   | `UNAUTHENTICATED`              | User not logged in                |
| 403   | `FORBIDDEN`                    | Caller does not have `admin` role |
| 404   | `PROFILE_NOT_FOUND`            | `businessId` does not exist       |

---

## 3. Authentication Flow

```
App Launch
    │
    ▼
Check auth state (Firebase Auth onAuthStateChanged)
    │
    ├── Authenticated ──▶ Home Screen
    │
    └── Unauthenticated
            │
            ▼
        Phone Input Screen
            │
            ▼
        Send OTP (Firebase verifyPhoneNumber)
            │
            ▼
        OTP Verification Screen
            │
            ├── Success ──▶ Home Screen
            │
            └── Failure ──▶ Error message
```

- Phone auth uses Firebase's reCAPTCHA verification (Android: SafetyNet; iOS: APNs).
- Session persistence is handled automatically by Firebase Auth SDK.

---

## 4. Rate Limiting

Rate limiting is enforced by Cloud Functions (not Firestore Security Rules).

| Endpoint                 | Limit                     | Window  |
| ------------------------ | ------------------------- | ------- |
| `lookupPhoneNumber`      | 100 requests per user     | 1 min   |
| `submitReport`           | 50 reports per user       | 1 hour  |
| `claimBusinessProfile`   | 3 claims per user         | 24 hours|
| `verifyBusinessProfile`  | 100 verifications per admin | 1 hour |

When a limit is exceeded, the function returns HTTP 429 with error code `RATE_LIMIT_EXCEEDED` and a `retryAfter` field in seconds.

---

## 5. Error Codes

| Code                   | HTTP Status | Description                              |
| ---------------------- | ----------- | ---------------------------------------- |
| `OK`                   | 200         | Success                                  |
| `INVALID_ARGUMENT`     | 400         | One or more request fields are invalid   |
| `INVALID_PHONE_NUMBER` | 400         | Phone number does not match E.164        |
| `INVALID_REPORT_TYPE`  | 400         | `type` must be one of: spam, scam, etc.  |
| `DUPLICATE_REPORT`     | 400         | Same report already exists in 24h window |
| `UNAUTHENTICATED`      | 401         | No valid auth token provided             |
| `FORBIDDEN`            | 403         | Insufficient permissions                 |
| `NOT_FOUND`            | 404         | Resource does not exist                  |
| `PROFILE_EXISTS`       | 409         | Business profile already exists          |
| `RATE_LIMIT_EXCEEDED`  | 429         | Too many requests                        |
| `INTERNAL`             | 500         | Unexpected server error                  |

---

## 6. Request/Response Format

All callable functions follow the callable protocol:

**Request Headers (auto-set by SDK):**

- `Content-Type: application/json`
- `Authorization: Bearer <Firebase ID Token>`
- `X-Firebase-AppCheck: <App Check Token>`

**Response Envelope:**

```json
{
  "success": true,
  "data": { ... }
}
```

**Error Envelope:**

```json
{
  "success": false,
  "error": {
    "code": "RATE_LIMIT_EXCEEDED",
    "message": "Too many requests. Retry after 42 seconds.",
    "retryAfter": 42
  }
}
```
