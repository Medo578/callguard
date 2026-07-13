# CallGuard — Architecture

## 1. Clean Architecture

CallGuard follows **Clean Architecture** as popularised by Robert C. Martin. The codebase is divided into three concentric layers:

```
┌─────────────────────────────────────────────────────────────────────┐
│                      Presentation Layer                              │
│  Responsibilities: UI rendering, user input handling, state display │
│  Contains: Widgets, Pages, Riverpod Notifiers / AsyncNotifiers,    │
│            custom Widgets, and state classes (freezed)              │
│  Depends on: Domain Layer (abstract use-cases & entities)           │
└─────────────────────────────────────────────────────────────────────┘
                               │ calls
                               ▼
┌─────────────────────────────────────────────────────────────────────┐
│                         Domain Layer                                 │
│  Responsibilities: Business logic, enterprise-wide rules,          │
│                    use-case orchestration                           │
│  Contains: Entities (immutable data classes), Use Cases (singleton │
│            classes with single methods), Repository interfaces     │
│  Dependencies: ZERO — no Flutter, no Firebase, no external libs    │
└─────────────────────────────────────────────────────────────────────┘
                               │ implements
                               ▼
┌─────────────────────────────────────────────────────────────────────┐
│                          Data Layer                                  │
│  Responsibilities: Data retrieval & persistence, API calls,        │
│                    local caching                                    │
│  Contains: Repository implementations, DataSources (remote &       │
│            local), DTOs (data transfer objects), Mappers            │
│  Dependencies: Domain Layer, Firebase SDK, shared_preferences,     │
│                hive, etc.                                           │
└─────────────────────────────────────────────────────────────────────┘
```

### Why Clean Architecture?

- **Testability** — Domain use-cases can be unit-tested without Flutter or Firebase.
- **Maintainability** — Swapping a data source (e.g., Firebase → Supabase) only touches the Data layer.
- **Separation of Concerns** — UI never speaks directly to Firestore.
- **Scalability** — New features can be added as isolated modules.

---

## 2. Feature-First Structure

Each feature is a self-contained directory with its own `data/`, `domain/`, and `presentation/` sub-directories:

```
features/
├── auth/
│   ├── data/
│   │   ├── datasources/
│   │   │   └── auth_remote_data_source.dart
│   │   ├── repositories/
│   │   │   └── auth_repository_impl.dart
│   │   └── mappers/
│   │       └── user_mapper.dart
│   ├── domain/
│   │   ├── entities/
│   │   │   └── user.dart
│   │   ├── repositories/
│   │   │   └── auth_repository.dart       # abstract
│   │   └── usecases/
│   │       ├── sign_in_with_phone.dart
│   │       └── verify_otp.dart
│   └── presentation/
│       ├── providers/
│       │   └── auth_provider.dart
│       ├── pages/
│       │   ├── login_page.dart
│       │   └── otp_verification_page.dart
│       └── widgets/
│           └── phone_input_field.dart
├── caller_id/
├── reporting/
├── block_list/
├── search/
└── business/
```

### Feature Boundaries

| Boundary          | Rule                                                                  |
| ----------------- | --------------------------------------------------------------------- |
| **Intra-feature** | `data` → `domain` → `presentation` (unidirectional)                   |
| **Inter-feature** | A feature may depend on another feature's **domain** layer only.      |
| **Cross-cutting** | Shared utilities live in `core/`, never in a feature directory.       |

---

## 3. Data Flow

### Caller ID Lookup Flow

```
Incoming Call (Platform Channel)
        │
        ▼
┌────────────────┐     ┌────────────────────┐     ┌───────────────────┐
│  CallerIdPage  │────▶│ CallerIdNotifier   │────▶│ GetCallerIdUseCase│
│  (Presentation)│     │  (Riverpod)        │     │  (Domain)         │
└────────────────┘     └────────────────────┘     └───────────────────┘
                                                          │
                                                          ▼
                                               ┌─────────────────────┐
                                               │  PhoneRepoImpl      │
                                               │  (Data)             │
                                               └────────┬────────────┘
                                                        │
                                              ┌─────────┼─────────┐
                                              │         │         │
                                              ▼         ▼         ▼
                                      ┌──────────┐ ┌──────┐ ┌──────────┐
                                      │ Firestore │ │ Hive │ │ Remote   │
                                      │ (Remote)  │ │(Cache)│ │ Config   │
                                      └──────────┘ └──────┘ └──────────┘
```

### Report Submission Flow

```
User submits report (UI)
        │
        ▼
┌────────────────┐     ┌───────────────────────────┐     ┌───────────────────┐
│ ReportPage     │────▶│ SubmitReportNotifier       │────▶│ SubmitReportUC    │
│ (Presentation) │     │ (Riverpod)                 │     │ (Domain)          │
└────────────────┘     └───────────────────────────┘     └───────────────────┘
                                                                   │
                                                                   ▼
                                                        ┌────────────────────┐
                                                        │ ReportRepoImpl    │
                                                        │ (Data)            │
                                                        └────────┬──────────┘
                                                                 │
                                                         ┌───────┴───────┐
                                                         │               │
                                                         ▼               ▼
                                                 ┌─────────────┐  ┌──────────┐
                                                 │ Firestore   │  │ Hive Q   │
                                                 │ (Online)    │  │ (Offline)│
                                                 └─────────────┘  └──────────┘
```

---

## 4. State Management (Riverpod)

### Provider Types Used

| Provider Type           | Use Case                                      |
| ----------------------- | --------------------------------------------- |
| `Provider<T>`           | Injectable singletons (repositories, use-cases)|
| `FutureProvider<T>`     | One-shot async reads (user profile fetch)      |
| `StreamProvider<T>`     | Real-time subscriptions (reputation changes)   |
| `NotifierProvider<T>`   | Mutable synchronous state (form state)          |
| `AsyncNotifierProvider` | Mutable async state with error/loading states  |
| `family` modifiers      | Parameterised providers (caller ID by number)  |

### Dependency Injection

All DI is handled through Riverpod providers — no third-party DI container is needed.

```dart
// Domain layer — no Flutter dependency
@riverpod
GetCallerIdUseCase getCallerIdUseCase(GetCallerIdUseCaseRef ref) {
  return GetCallerIdUseCase(
    repository: ref.watch(phoneNumberRepositoryProvider),
  );
}

// Data layer
@riverpod
PhoneNumberRepository phoneNumberRepository(PhoneNumberRepositoryRef ref) {
  return PhoneNumberRepositoryImpl(
    remoteDataSource: ref.watch(phoneNumberRemoteDataSourceProvider),
    localDataSource: ref.watch(phoneNumberLocalDataSourceProvider),
  );
}

// Presentation layer
@riverpod
class CallerIdNotifier extends _$CallerIdNotifier {
  @override
  Future<String?> build(String phoneNumber) async {
    final useCase = ref.watch(getCallerIdUseCaseProvider);
    return useCase(phoneNumber);
  }
}
```

### Code Generation

Riverpod providers are annotated with `@riverpod` and source-generated using `build_runner`:

```bash
dart run build_runner build --delete-conflicting-outputs
```

---

## 5. Security Architecture

### Firestore Security Rules

- **Ownership** — Users may only write to documents where `userId == request.auth.uid`.
- **Phone Numbers** — `phone_numbers` collection is world-readable (for caller ID to work without auth) but only authenticated users may write reports.
- **Business Profiles** — Only verified users with `admin` claim may create/update.
- **Rate Limiting** — Enforced via Cloud Functions; functions check Firestore for request counts per user per window.

### App Check

- Android: SafetyNet (or Play Integrity, depending on device support).
- iOS: DeviceCheck.
- Web: reCAPTCHA v3.
- All Firestore and Cloud Functions requests are gated by App Check.

### Authentication

- **Phone Auth** — Primary method. Firebase verifies SMS OTP.
- **Email/Password** — Secondary method for admin panel access.
- **Custom Claims** — Admin role assigned via Cloud Function after business verification.

### Data Encryption

- At rest: Firebase Firestore encrypts all data at rest (AES-256).
- In transit: TLS 1.3 for all network calls.
- Phone numbers are stored as plaintext — this is by design to enable reverse lookup. Users consent during onboarding.

---

## 6. Offline Support

CallGuard uses a **multi-layered caching strategy:**

### Cache Layers

| Layer       | Technology        | Stores                              | Eviction          |
| ----------- | ----------------- | ----------------------------------- | ----------------- |
| **Memory**  | Riverpod          | Current lookup results              | Widget dispose    |
| **Disk**    | Hive              | Recent lookups, block list, reports | 7-day TTL         |
| **Remote**  | Firestore (cache) | Business profiles, user data        | Firebase SDK      |

### Offline Queue

When the device is offline, report submissions are queued in Hive:

```
ReportSubmitted
    └── pendingReports Hive Box
            └── Connectivity恢复
                    └── FlushQueueUseCase
                            └── Firestore (batched writes)
```

Key classes:
- `ReportLocalDataSource` — reads/writes to Hive.
- `PendingReportQueue` — manages the offline queue with retry logic.
- `ConnectivityService` — wraps `connectivity_plus` to monitor network state.

---

## 7. Caching Strategy

| Data Type            | Cache Duration | Invalidation Trigger                     |
| -------------------- | -------------- | ---------------------------------------- |
| Phone number profile | 24 hours       | New report submitted for that number     |
| Business profile     | 1 hour         | Admin update                             |
| User block list      | Real-time      | Firestore snapshot listener              |
| Reported numbers     | 7 days         | Age-based TTL in Hive box                |
| Remote Config        | 12 hours       | Manual fetch in settings; app restart    |

---

## 8. Reputation Algorithm

The reputation score for a phone number is computed by a Cloud Function triggered on `report` writes:

```
Weighted Score = Σ (report.weight) / (1 + total_reports)

Where report.weight depends on:
  - spam        → 1.0
  - scam        → 2.0
  - telemarketer → 0.5
  - robocall    → 1.5

Categories:
  0.00 – 0.25 → Safe
  0.25 – 0.50 → Low Risk
  0.50 – 0.75 → Suspicious
  0.75 – 1.00 → High Risk
```
