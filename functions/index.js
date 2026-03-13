/**
 * Aqari App - Firebase Cloud Functions
 * نظام المناقصات العكسية (Reverse Bidding System)
 *
 * الوظائف:
 * 1. onNewBid - إشعار صاحب المشروع عند تقديم عرض جديد
 * 2. onBidAccepted - إشعار المقاول عند قبول عرضه
 * 3. onBidRejected - إشعار المقاول عند رفض عرضه
 * 4. onProjectCreated - إشعار الإدارة عند إنشاء مشروع جديد
 * 5. cleanupExpiredProjects - تنظيف المشاريع المنتهية (مجدول)
 */

const { onDocumentCreated, onDocumentUpdated } = require("firebase-functions/v2/firestore");
const { onSchedule } = require("firebase-functions/v2/scheduler");
const { initializeApp } = require("firebase-admin/app");
const { getFirestore, FieldValue } = require("firebase-admin/firestore");
const { getMessaging } = require("firebase-admin/messaging");

initializeApp();
const db = getFirestore();
const messaging = getMessaging();

// ===================================================================
// 1. إشعار صاحب المشروع عند تقديم عرض جديد
// Trigger: onCreate on projects/{projectId}/bids/{bidId}
// ===================================================================
exports.onNewBid = onDocumentCreated(
  "projects/{projectId}/bids/{bidId}",
  async (event) => {
    const snap = event.data;
    if (!snap) return null;

    const bid = snap.data();
    const projectId = event.params.projectId;

    try {
      // جلب بيانات المشروع
      const projectDoc = await db.collection("projects").doc(projectId).get();
      if (!projectDoc.exists) return null;

      const project = projectDoc.data();
      const clientId = project.clientId;
      const clientFcmToken = project.clientFcmToken;

      // تحديث عدد العروض في المشروع
      await db.collection("projects").doc(projectId).update({
        bidsCount: FieldValue.increment(1),
        updatedAt: FieldValue.serverTimestamp(),
      });

      // إنشاء إشعار داخلي للعميل
      await db.collection("notifications").add({
        userId: clientId,
        title: "عرض جديد على مشروعك",
        body: `قدم ${bid.agentName} عرض سعر بقيمة ${formatPrice(bid.priceOffer)} ريال على مشروع "${project.title}"`,
        type: "newBid",
        projectId: projectId,
        bidId: event.params.bidId,
        isRead: false,
        createdAt: FieldValue.serverTimestamp(),
      });

      // إرسال إشعار FCM للعميل
      if (clientFcmToken) {
        await messaging.send({
          token: clientFcmToken,
          notification: {
            title: "عرض جديد على مشروعك 📋",
            body: `${bid.agentName} قدم عرض بقيمة ${formatPrice(bid.priceOffer)} ريال`,
          },
          data: {
            type: "newBid",
            projectId: projectId,
            bidId: event.params.bidId,
          },
          android: {
            priority: "high",
            notification: {
              channelId: "bids_channel",
              sound: "default",
            },
          },
          apns: {
            payload: {
              aps: {
                sound: "default",
                badge: 1,
              },
            },
          },
        });
      }

      console.log(`✅ New bid notification sent to client ${clientId} for project ${projectId}`);
    } catch (error) {
      console.error("❌ Error in onNewBid:", error);
    }

    return null;
  }
);

// ===================================================================
// 2. إشعار المقاول عند قبول عرضه (ترسية)
// Trigger: onUpdate on projects/{projectId}/bids/{bidId}
// ===================================================================
exports.onBidStatusChanged = onDocumentUpdated(
  "projects/{projectId}/bids/{bidId}",
  async (event) => {
    const before = event.data.before.data();
    const after = event.data.after.data();
    const projectId = event.params.projectId;
    const bidId = event.params.bidId;

    // تحقق من تغير الحالة
    if (before.status === after.status) return null;

    try {
      // جلب بيانات المشروع
      const projectDoc = await db.collection("projects").doc(projectId).get();
      if (!projectDoc.exists) return null;

      const project = projectDoc.data();

      if (after.status === "accepted") {
        // === تم قبول العرض (ترسية) ===

        // إشعار داخلي للمقاول
        await db.collection("notifications").add({
          userId: after.agentId,
          title: "🎉 تمت الترسية على عرضك!",
          body: `تم قبول عرضك على مشروع "${project.title}" بقيمة ${formatPrice(after.priceOffer)} ريال. تواصل مع صاحب المشروع لبدء العمل.`,
          type: "bidAccepted",
          projectId: projectId,
          bidId: bidId,
          isRead: false,
          createdAt: FieldValue.serverTimestamp(),
        });

        // إرسال FCM للمقاول
        if (after.agentFcmToken) {
          await messaging.send({
            token: after.agentFcmToken,
            notification: {
              title: "🎉 تمت الترسية على عرضك!",
              body: `تم قبول عرضك على "${project.title}"`,
            },
            data: {
              type: "bidAccepted",
              projectId: projectId,
              bidId: bidId,
            },
            android: {
              priority: "high",
              notification: {
                channelId: "bids_channel",
                sound: "default",
              },
            },
          });
        }

        console.log(`✅ Bid accepted notification sent to agent ${after.agentId}`);

      } else if (after.status === "rejected") {
        // === تم رفض العرض ===

        await db.collection("notifications").add({
          userId: after.agentId,
          title: "لم يتم قبول عرضك",
          body: `للأسف لم يتم قبول عرضك على مشروع "${project.title}". يمكنك تقديم عروض على مشاريع أخرى.`,
          type: "bidRejected",
          projectId: projectId,
          bidId: bidId,
          isRead: false,
          createdAt: FieldValue.serverTimestamp(),
        });

        // إرسال FCM
        if (after.agentFcmToken) {
          await messaging.send({
            token: after.agentFcmToken,
            notification: {
              title: "تحديث حالة عرضك",
              body: `لم يتم قبول عرضك على "${project.title}"`,
            },
            data: {
              type: "bidRejected",
              projectId: projectId,
              bidId: bidId,
            },
            android: {
              priority: "normal",
              notification: {
                channelId: "bids_channel",
              },
            },
          });
        }

        console.log(`ℹ️ Bid rejected notification sent to agent ${after.agentId}`);
      }
    } catch (error) {
      console.error("❌ Error in onBidStatusChanged:", error);
    }

    return null;
  }
);

// ===================================================================
// 3. إشعار عند إنشاء مشروع جديد (للإدارة)
// Trigger: onCreate on projects/{projectId}
// ===================================================================
exports.onProjectCreated = onDocumentCreated(
  "projects/{projectId}",
  async (event) => {
    const snap = event.data;
    if (!snap) return null;

    const project = snap.data();
    const projectId = event.params.projectId;

    try {
      // إشعار كل المشرفين (Admin)
      const adminsSnap = await db
        .collection("users")
        .where("role", "==", "admin")
        .get();

      const promises = adminsSnap.docs.map(async (adminDoc) => {
        const admin = adminDoc.data();

        await db.collection("notifications").add({
          userId: adminDoc.id,
          title: "مشروع جديد بانتظار المراجعة",
          body: `"${project.title}" - ${project.category} - ${project.city}`,
          type: "system",
          projectId: projectId,
          isRead: false,
          createdAt: FieldValue.serverTimestamp(),
        });

        if (admin.fcmToken) {
          await messaging.send({
            token: admin.fcmToken,
            notification: {
              title: "مشروع جديد بانتظار المراجعة 📝",
              body: `${project.title} - ${project.category}`,
            },
            data: {
              type: "newProject",
              projectId: projectId,
            },
          });
        }
      });

      await Promise.all(promises);
      console.log(`✅ New project notification sent to admins for ${projectId}`);
    } catch (error) {
      console.error("❌ Error in onProjectCreated:", error);
    }

    return null;
  }
);

// ===================================================================
// 4. تنبيه المقاولين عند الموافقة على مشروع (نشره للمناقصة)
// Trigger: onUpdate on projects/{projectId}
// ===================================================================
exports.onProjectApproved = onDocumentUpdated(
  "projects/{projectId}",
  async (event) => {
    const before = event.data.before.data();
    const after = event.data.after.data();
    const projectId = event.params.projectId;

    // التحقق من تغير حالة الموافقة
    if (before.approvalStatus === after.approvalStatus) return null;
    if (after.approvalStatus !== "approved") return null;

    try {
      // إشعار عام لجميع المقاولين (agents/providers)
      // يمكن تصفية حسب التخصص (category)
      const agentsSnap = await db
        .collection("users")
        .where("role", "==", "provider")
        .limit(500)
        .get();

      const topic = `category_${after.category}`;

      // إرسال إشعار لموضوع التصنيف
      await messaging.send({
        topic: topic,
        notification: {
          title: "مشروع جديد متاح للمناقصة 🏗️",
          body: `${after.title} - ${after.city} - الميزانية: ${formatPrice(after.budgetMin)} - ${formatPrice(after.budgetMax)} ريال`,
        },
        data: {
          type: "newOpenProject",
          projectId: projectId,
          category: after.category,
        },
        android: {
          priority: "high",
          notification: {
            channelId: "projects_channel",
            sound: "default",
          },
        },
      });

      // إشعار صاحب المشروع بالموافقة
      if (after.clientFcmToken) {
        await messaging.send({
          token: after.clientFcmToken,
          notification: {
            title: "تمت الموافقة على مشروعك ✅",
            body: `مشروع "${after.title}" تم نشره وأصبح متاحاً لاستقبال عروض المقاولين.`,
          },
          data: {
            type: "projectApproved",
            projectId: projectId,
          },
        });
      }

      console.log(`✅ Project approved notifications sent for ${projectId}`);
    } catch (error) {
      console.error("❌ Error in onProjectApproved:", error);
    }

    return null;
  }
);

// ===================================================================
// 5. تنظيف المشاريع - مهمة مجدولة (كل يوم في 3 صباحاً)
// ===================================================================
exports.cleanupExpiredProjects = onSchedule(
  {
    schedule: "0 3 * * *",
    timeZone: "Asia/Riyadh",
  },
  async () => {
    try {
      // إغلاق المشاريع المفتوحة لأكثر من 90 يوماً
      const ninetyDaysAgo = new Date();
      ninetyDaysAgo.setDate(ninetyDaysAgo.getDate() - 90);

      const expiredSnap = await db
        .collection("projects")
        .where("status", "==", "open")
        .where("createdAt", "<", ninetyDaysAgo)
        .get();

      const batch = db.batch();
      let count = 0;

      expiredSnap.docs.forEach((doc) => {
        batch.update(doc.ref, {
          status: "cancelled",
          updatedAt: FieldValue.serverTimestamp(),
        });
        count++;
      });

      if (count > 0) {
        await batch.commit();
        console.log(`✅ Cleaned up ${count} expired projects`);
      } else {
        console.log("ℹ️ No expired projects to clean up");
      }
    } catch (error) {
      console.error("❌ Error in cleanupExpiredProjects:", error);
    }

    return null;
  }
);

// ===================================================================
// Helper: تنسيق السعر
// ===================================================================
function formatPrice(price) {
  if (!price) return "0";
  return new Intl.NumberFormat("ar-SA").format(price);
}
