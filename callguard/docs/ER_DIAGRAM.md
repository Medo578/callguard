# CallGuard — Entity Relationship Diagram

## 1. Entity Overview

```
┌─────────────────┐       ┌────────────────────────┐
│      User       │       │     PhoneNumber        │
├─────────────────┤       ├────────────────────────┤
│ PK userId:string│       │ PK phoneNumber:string  │
│ phoneNumber     │       │ reputation:number      │
│ displayName?    │       │ category:string        │
│ email?          │       │ totalReports:number    │
│ role:string     │       │ lastReportedAt:ts      │
│ isBlocked:bool  │       │ tags:array<string>     │
│ createdAt:ts    │       │ spamCount:number       │
│ lastLoginAt:ts  │       │ scamCount:number       │
│ deviceTokens[]  │       │ telemarketerCount:num  │
└────────┬────────┘       │ robocallCount:number   │
         │                │ createdAt:ts           │
         │ 1              │ updatedAt:ts           │
         │                └───────────┬────────────┘
         │                            │
         │                            │
         │ N                          │ N
         ▼                            ▼
┌──────────────────┐      ┌─────────────────────┐
│    BlockList     │      │      Report         │
│ (subcollection)  │      │                     │
├──────────────────┤      ├─────────────────────┤
│ PK phoneNum:str  │      │ PK reportId:string  │
│ FK userId:string │      │ FK userId:string    │
│ createdAt:ts     │      │ FK phoneNum:string  │
│ notes?:string    │      │ type:string         │
└──────────────────┘      │ description?:string │
                          │ callTimestamp?:ts   │
                          │ createdAt:ts        │
                          │ source:string       │
                          └─────────────────────┘

┌──────────────────────────┐
│     BusinessProfile      │
├──────────────────────────┤
│ PK businessId:string     │
│ phoneNumber:string       │
│ businessName:string      │
│ category:string          │
│ address?:string          │
│ website?:string          │
│ email?:string            │
│ verified:bool            │
│ verifiedBy?:string       │
│ createdAt:ts             │
│ updatedAt:ts             │
└──────────────────────────┘
```

---

## 2. Entity Relationships

| Entity A        | Relationship | Entity B           | Cardinality | Description                                       |
| --------------- | ------------ | ------------------ | ----------- | ------------------------------------------------- |
| `User`          | has-many     | `BlockList`        | 1 : N       | A user can block many phone numbers.              |
| `User`          | has-many     | `Report`           | 1 : N       | A user can submit many reports.                   |
| `PhoneNumber`   | has-many     | `Report`           | 1 : N       | A phone number can receive many reports.          |
| `PhoneNumber`   | has-zero/one | `BusinessProfile`  | 1 : 0..1    | A phone number may have an associated business.   |
| `User` (Admin)  | has-many     | `BusinessProfile`  | 1 : N       | An admin can verify many business profiles.       |

---

## 3. Indexes

### Composite Indexes (Firestore)

| Collection      | Fields                                            | Purpose                             |
| --------------- | ------------------------------------------------- | ----------------------------------- |
| `reports`       | `phoneNumber` ASC, `createdAt` DESC               | Recent reports for a phone number   |
| `reports`       | `userId` ASC, `createdAt` DESC                    | User's report history               |
| `reports`       | `type` ASC, `createdAt` DESC                      | Reports filtered by type (admin)    |
| `phone_numbers` | `reputation` DESC, `totalReports` DESC             | Most-reported numbers (admin view) |
| `phone_numbers` | `updatedAt` DESC                                  | Recently updated numbers            |

### Required Indexes (in `firestore.indexes.json`)

```json
{
  "indexes": [
    {
      "collectionGroup": "reports",
      "queryScope": "COLLECTION",
      "fields": [
        { "fieldPath": "phoneNumber", "order": "ASCENDING" },
        { "fieldPath": "createdAt", "order": "DESCENDING" }
      ]
    },
    {
      "collectionGroup": "reports",
      "queryScope": "COLLECTION",
      "fields": [
        { "fieldPath": "userId", "order": "ASCENDING" },
        { "fieldPath": "createdAt", "order": "DESCENDING" }
      ]
    },
    {
      "collectionGroup": "reports",
      "queryScope": "COLLECTION",
      "fields": [
        { "fieldPath": "type", "order": "ASCENDING" },
        { "fieldPath": "createdAt", "order": "DESCENDING" }
      ]
    },
    {
      "collectionGroup": "phone_numbers",
      "queryScope": "COLLECTION",
      "fields": [
        { "fieldPath": "reputation", "order": "DESCENDING" },
        { "fieldPath": "totalReports", "order": "DESCENDING" }
      ]
    }
  ],
  "fieldOverrides": []
}
```

---

## 4. Collection Structure (Firestore)

```
/users/{userId}                              ← Document
  ├── block_lists/{phoneNumber}              ← Subcollection (documents)

/phone_numbers/{phoneNumber}                 ← Document

/reports/{reportId}                          ← Document

/business_profiles/{businessId}              ← Document
```

### Aggregation Queries

- **PhoneNumber reputation** is calculated by a Cloud Function triggered on each `reports` document write.
- **Tags** on `phone_numbers` are an aggregated array of unique report type strings (maintained by the same Cloud Function).
- **Counts** (`spamCount`, `scamCount`, etc.) are incremented atomically via the Cloud Function using `FieldValue.increment()`.

### Data Integrity

- Reports are standalone documents (not subcollections) to allow cross-collection queries and avoid hot-spotting under high-traffic phone numbers.
- The `phoneNumber` field on `reports` is a plain string, not a reference — this avoids the need for a `CollectionGroup` index on references.
- `BlockList` is a subcollection of `users` to enforce per-user data isolation via Security Rules.
