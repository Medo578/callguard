import * as functions from 'firebase-functions';
import * as admin from 'firebase-admin';
import * as PhoneNumberUtil from 'google-libphonenumber';

admin.initializeApp();

const db = admin.firestore();
const phoneUtil = PhoneNumberUtil.PhoneNumberUtil.getInstance();

// ============================================================
// Types
// ============================================================

interface Report {
  phoneNumber: string;
  category: string;
  description?: string;
  reporterId: string;
  createdAt: FirebaseFirestore.Timestamp;
}

interface PhoneNumberDoc {
  phoneNumber: string;
  spamScore: number;
  reportsCount: number;
  categories: Record<string, number>;
  lastReportedAt: FirebaseFirestore.Timestamp;
  createdAt: FirebaseFirestore.Timestamp;
  updatedAt: FirebaseFirestore.Timestamp;
}

interface NotificationDoc {
  userId: string;
  title: string;
  body: string;
  type: string;
  data?: Record<string, unknown>;
  createdAt: FirebaseFirestore.Timestamp;
  read: boolean;
}

// ============================================================
// Helpers
// ============================================================

const SPAM_WEIGHTS: Record<string, number> = {
  scam: 40,
  spam: 30,
  harassment: 35,
  robocall: 25,
  telemarketer: 20,
  unknown: 10,
  legitimate: 0,
};

const MIN_REPORTS_FOR_SCORE = 2;
const RATE_LIMIT_WINDOW_MS = 60 * 1000;
const RATE_LIMIT_MAX_CALLS = 30;
const rateLimitMap = new Map<string, number[]>();

function isRateLimited(userId: string): boolean {
  const now = Date.now();
  const timestamps = rateLimitMap.get(userId) || [];
  const recent = timestamps.filter((t) => now - t < RATE_LIMIT_WINDOW_MS);
  if (recent.length >= RATE_LIMIT_MAX_CALLS) {
    return true;
  }
  recent.push(now);
  rateLimitMap.set(userId, recent);
  return false;
}

function calculateSpamScore(reports: Report[]): number {
  if (reports.length < MIN_REPORTS_FOR_SCORE) {
    return 0;
  }
  const categoryScores = reports.map((r) => SPAM_WEIGHTS[r.category] ?? 10);
  const sum = categoryScores.reduce((a, b) => a + b, 0);
  const avg = sum / categoryScores.length;
  const capped = Math.min(avg, 100);
  const reportMultiplier = Math.min(reports.length / 10, 1.5);
  return Math.round(capped * reportMultiplier);
}

function aggregateCategories(reports: Report[]): Record<string, number> {
  const categories: Record<string, number> = {};
  for (const report of reports) {
    const cat = report.category;
    categories[cat] = (categories[cat] || 0) + 1;
  }
  return categories;
}

async function getReportsForPhone(phoneNumber: string): Promise<Report[]> {
  const snapshot = await db
    .collection('reports')
    .where('phoneNumber', '==', phoneNumber)
    .get();
  return snapshot.docs.map((d) => d.data() as Report);
}

async function updatePhoneReputation(phoneNumber: string): Promise<void> {
  const reports = await getReportsForPhone(phoneNumber);
  const spamScore = calculateSpamScore(reports);
  const categories = aggregateCategories(reports);
  const now = admin.firestore.Timestamp.now();

  const phoneDoc: PhoneNumberDoc = {
    phoneNumber,
    spamScore,
    reportsCount: reports.length,
    categories,
    lastReportedAt: now,
    createdAt: now,
    updatedAt: now,
  };

  await db.collection('phone_numbers').doc(phoneNumber).set(phoneDoc, { merge: true });
}

// ============================================================
// Firestore Triggers
// ============================================================

export const onNewReport = functions.firestore
  .document('reports/{reportId}')
  .onCreate(async (snap, context) => {
    const report = snap.data() as Report;
    const { phoneNumber } = report;

    try {
      await updatePhoneReputation(phoneNumber);
      functions.logger.info(`Updated reputation for ${phoneNumber} after new report`);
    } catch (error) {
      functions.logger.error(`Failed to update reputation for ${phoneNumber}:`, error);
      throw error;
    }
  });

export const onReportDelete = functions.firestore
  .document('reports/{reportId}')
  .onDelete(async (snap, context) => {
    const report = snap.data() as Report;
    const { phoneNumber } = report;

    try {
      await updatePhoneReputation(phoneNumber);
      functions.logger.info(`Recalculated reputation for ${phoneNumber} after report deletion`);
    } catch (error) {
      functions.logger.error(`Failed to recalculate reputation for ${phoneNumber}:`, error);
      throw error;
    }
  });

// ============================================================
// Callable Functions
// ============================================================

export const updateSpamScore = functions.https.onCall(async (data, context) => {
  if (!context.auth) {
    throw new functions.https.HttpsError(
      'unauthenticated',
      'You must be signed in to update spam scores.',
    );
  }

  const { phoneNumber } = data;
  if (!phoneNumber || typeof phoneNumber !== 'string') {
    throw new functions.https.HttpsError(
      'invalid-argument',
      'A valid phoneNumber is required.',
    );
  }

  try {
    await updatePhoneReputation(phoneNumber);
    const doc = await db.collection('phone_numbers').doc(phoneNumber).get();
    return { success: true, data: doc.data() ?? null };
  } catch (error) {
    functions.logger.error(`Error updating spam score for ${phoneNumber}:`, error);
    throw new functions.https.HttpsError('internal', 'Failed to update spam score.');
  }
});

export const validatePhoneNumber = functions.https.onCall(async (data, context) => {
  if (!context.auth) {
    throw new functions.https.HttpsError(
      'unauthenticated',
      'You must be signed in to validate phone numbers.',
    );
  }

  const { phoneNumber, defaultRegion } = data;
  if (!phoneNumber || typeof phoneNumber !== 'string') {
    throw new functions.https.HttpsError(
      'invalid-argument',
      'A valid phoneNumber is required.',
    );
  }

  try {
    const region = (defaultRegion as string) || 'US';
    const number = phoneUtil.parseAndKeepRawInput(phoneNumber, region);
    const isValid = phoneUtil.isValidNumber(number);
    const isPossible = phoneUtil.isPossibleNumber(number);

    if (!isValid) {
      return {
        valid: false,
        possible: isPossible,
        normalized: null,
        formatted: null,
        countryCode: null,
        nationalNumber: null,
        error: 'Invalid phone number',
      };
    }

    return {
      valid: true,
      possible: isPossible,
      normalized: phoneUtil.format(number, PhoneNumberUtil.PhoneNumberFormat.E164),
      formatted: phoneUtil.format(number, PhoneNumberUtil.PhoneNumberFormat.INTERNATIONAL),
      countryCode: number.getCountryCode(),
      nationalNumber: number.getNationalNumber(),
      error: null,
    };
  } catch (error) {
    functions.logger.error('Phone number validation error:', error);
    return {
      valid: false,
      possible: false,
      normalized: null,
      formatted: null,
      countryCode: null,
      nationalNumber: null,
      error: 'Failed to validate phone number',
    };
  }
});

export const searchPhoneNumber = functions.https.onCall(async (data, context) => {
  if (!context.auth) {
    throw new functions.https.HttpsError(
      'unauthenticated',
      'You must be signed in to search phone numbers.',
    );
  }

  if (isRateLimited(context.auth.uid)) {
    throw new functions.https.HttpsError(
      'resource-exhausted',
      'Rate limit exceeded. Maximum 30 searches per minute.',
    );
  }

  const { phoneNumber } = data;
  if (!phoneNumber || typeof phoneNumber !== 'string') {
    throw new functions.https.HttpsError(
      'invalid-argument',
      'A valid phoneNumber is required.',
    );
  }

  try {
    const doc = await db.collection('phone_numbers').doc(phoneNumber).get();
    if (!doc.exists) {
      return {
        found: false,
        data: null,
      };
    }

    const phoneData = doc.data() as PhoneNumberDoc;
    return {
      found: true,
      data: {
        phoneNumber: phoneData.phoneNumber,
        spamScore: phoneData.spamScore,
        reportsCount: phoneData.reportsCount,
        categories: phoneData.categories,
        updatedAt: phoneData.updatedAt.toMillis(),
      },
    };
  } catch (error) {
    functions.logger.error(`Error searching phone number ${phoneNumber}:`, error);
    throw new functions.https.HttpsError('internal', 'Failed to search phone number.');
  }
});

// ============================================================
// Scheduled Functions
// ============================================================

export const cleanupOldData = functions.pubsub
  .schedule('0 3 * * *')
  .timeZone('UTC')
  .onRun(async (context) => {
    const thirtyDaysAgo = admin.firestore.Timestamp.fromDate(
      new Date(Date.now() - 30 * 24 * 60 * 60 * 1000),
    );
    const ninetyDaysAgo = admin.firestore.Timestamp.fromDate(
      new Date(Date.now() - 90 * 24 * 60 * 60 * 1000),
    );

    try {
      // Delete notifications older than 30 days
      const oldNotifications = await db
        .collection('notifications')
        .where('createdAt', '<', thirtyDaysAgo)
        .get();

      let deletedCount = 0;
      const batch = db.batch();
      oldNotifications.forEach((doc) => {
        batch.delete(doc.ref);
        deletedCount++;
      });

      if (deletedCount > 0) {
        await batch.commit();
      }

      // Soft-delete reports older than 90 days (move to archive)
      const oldReports = await db
        .collection('reports')
        .where('createdAt', '<', ninetyDaysAgo)
        .get();

      let archivedCount = 0;
      const archiveBatch = db.batch();
      oldReports.forEach((doc) => {
        const data = doc.data();
        archiveBatch.set(
          db.collection('archived_reports').doc(doc.id),
          { ...data, archivedAt: admin.firestore.Timestamp.now() },
        );
        archiveBatch.delete(doc.ref);
        archivedCount++;
      });

      if (archivedCount > 0) {
        await archiveBatch.commit();
      }

      functions.logger.info(
        `Cleanup complete: deleted ${deletedCount} notifications, archived ${archivedCount} reports`,
      );

      return null;
    } catch (error) {
      functions.logger.error('Cleanup failed:', error);
      throw error;
    }
  });

export const syncUserProfile = functions.auth
  .user()
  .onCreate(async (user) => {
    const { uid, email, displayName, photoURL } = user;

    try {
      const userData: Record<string, unknown> = {
        email: email || '',
        displayName: displayName || 'User',
        photoURL: photoURL || '',
        createdAt: admin.firestore.Timestamp.now(),
        lastLoginAt: admin.firestore.Timestamp.now(),
        phoneSettings: {
          callerIdEnabled: true,
          spamDetectionEnabled: true,
          blockUnknown: false,
        },
        notificationSettings: {
          pushEnabled: true,
          emailEnabled: false,
          smsEnabled: false,
        },
        stats: {
          reportsSubmitted: 0,
          searchesPerformed: 0,
        },
      };

      await db.collection('users').doc(uid).set(userData);
      functions.logger.info(`Created profile for user ${uid}`);
    } catch (error) {
      functions.logger.error(`Failed to create profile for user ${uid}:`, error);
      throw error;
    }
  });

export const generateStats = functions.pubsub
  .schedule('0 2 * * *')
  .timeZone('UTC')
  .onRun(async (context) => {
    try {
      const now = new Date();
      const startOfToday = new Date(now.getFullYear(), now.getMonth(), now.getDate());
      const startOfTodayTimestamp = admin.firestore.Timestamp.fromDate(startOfToday);
      const startOfYesterday = new Date(startOfToday.getTime() - 24 * 60 * 60 * 1000);
      const startOfYesterdayTimestamp = admin.firestore.Timestamp.fromDate(startOfYesterday);

      // Reports created yesterday
      const reportsSnapshot = await db
        .collection('reports')
        .where('createdAt', '>=', startOfYesterdayTimestamp)
        .where('createdAt', '<', startOfTodayTimestamp)
        .get();

      // New users yesterday
      const usersSnapshot = await db
        .collection('users')
        .where('createdAt', '>=', startOfYesterdayTimestamp)
        .where('createdAt', '<', startOfTodayTimestamp)
        .get();

      // Total phone numbers tracked
      const phoneNumbersSnapshot = await db
        .collection('phone_numbers')
        .count()
        .get();

      // Top spam categories
      const allReportsSnapshot = await db
        .collection('reports')
        .where('createdAt', '>=', startOfYesterdayTimestamp)
        .where('createdAt', '<', startOfTodayTimestamp)
        .get();

      const categoryCounts: Record<string, number> = {};
      allReportsSnapshot.forEach((doc) => {
        const data = doc.data() as Report;
        categoryCounts[data.category] = (categoryCounts[data.category] || 0) + 1;
      });

      const statData = {
        date: startOfYesterday.toISOString().split('T')[0],
        newReports: reportsSnapshot.size,
        newUsers: usersSnapshot.size,
        totalPhoneNumbers: phoneNumbersSnapshot.data().count,
        categoryBreakdown: categoryCounts,
        generatedAt: admin.firestore.Timestamp.now(),
      };

      await db.collection('stats').doc(statData.date).set(statData);
      functions.logger.info(`Generated stats for ${statData.date}`);
    } catch (error) {
      functions.logger.error('Failed to generate stats:', error);
      throw error;
    }
  });
