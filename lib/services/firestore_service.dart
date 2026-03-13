// ignore_for_file: depend_on_referenced_packages
// ملاحظة: هذا الملف يتطلب تثبيت حزم Firebase:
// flutter pub get
// firebase_core و cloud_firestore يجب أن تكون في pubspec.yaml

import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/project_model.dart';
import '../models/bid_model.dart';
import '../models/notification_model.dart';

/// خدمة Firebase Firestore لإدارة المشاريع ونظام المناقصات العكسية
/// تُستخدم فقط عند تفعيل Firebase في المشروع
class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ===== مراجع المجموعات =====
  CollectionReference get _projectsRef => _db.collection('projects');
  CollectionReference get _notificationsRef => _db.collection('notifications');

  CollectionReference _bidsRef(String projectId) =>
      _projectsRef.doc(projectId).collection('bids');

  // =============================================
  // ===== 1. عمليات المشاريع (Projects) =====
  // =============================================

  /// إنشاء مشروع جديد (العميل ينشر طلب مشروع)
  Future<String> createProject(Project project) async {
    final docRef = await _projectsRef.add(project.toMap());
    return docRef.id;
  }

  /// جلب جميع المشاريع المفتوحة (للوكلاء - Agent Discovery)
  Stream<List<Project>> getOpenProjects() {
    return _projectsRef
        .where('status', isEqualTo: ProjectStatus.open.name)
        .where('approvalStatus', isEqualTo: ApprovalStatus.approved.name)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) =>
                    Project.fromMap(doc.id, doc.data() as Map<String, dynamic>),
              )
              .toList(),
        );
  }

  /// جلب مشاريع عميل معين
  Stream<List<Project>> getClientProjects(String clientId) {
    return _projectsRef
        .where('clientId', isEqualTo: clientId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) =>
                    Project.fromMap(doc.id, doc.data() as Map<String, dynamic>),
              )
              .toList(),
        );
  }

  /// جلب مشروع واحد
  Future<Project?> getProject(String projectId) async {
    final doc = await _projectsRef.doc(projectId).get();
    if (!doc.exists) return null;
    return Project.fromMap(doc.id, doc.data() as Map<String, dynamic>);
  }

  /// الاستماع لتغييرات مشروع واحد
  Stream<Project?> watchProject(String projectId) {
    return _projectsRef.doc(projectId).snapshots().map((doc) {
      if (!doc.exists) return null;
      return Project.fromMap(doc.id, doc.data() as Map<String, dynamic>);
    });
  }

  /// تحديث حالة المشروع
  Future<void> updateProjectStatus(
    String projectId,
    ProjectStatus status,
  ) async {
    await _projectsRef.doc(projectId).update({
      'status': status.name,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  /// تحديث المشروع عند قبول عرض (ترسية)
  Future<void> acceptBidOnProject(
    String projectId,
    String bidId,
    String agentId,
  ) async {
    final batch = _db.batch();

    // تحديث المشروع
    batch.update(_projectsRef.doc(projectId), {
      'status': ProjectStatus.inProgress.name,
      'acceptedBidId': bidId,
      'acceptedAgentId': agentId,
      'updatedAt': FieldValue.serverTimestamp(),
    });

    // قبول العرض المختار
    batch.update(_bidsRef(projectId).doc(bidId), {
      'status': BidStatus.accepted.name,
      'updatedAt': FieldValue.serverTimestamp(),
    });

    await batch.commit();

    // رفض باقي العروض
    final otherBids = await _bidsRef(
      projectId,
    ).where('status', isEqualTo: BidStatus.pending.name).get();

    final rejectBatch = _db.batch();
    for (final doc in otherBids.docs) {
      rejectBatch.update(doc.reference, {
        'status': BidStatus.rejected.name,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }
    await rejectBatch.commit();
  }

  /// زيادة عداد العروض
  Future<void> incrementBidsCount(String projectId) async {
    await _projectsRef.doc(projectId).update({
      'bidsCount': FieldValue.increment(1),
    });
  }

  // =============================================
  // ===== 2. عمليات العروض (Bids) =====
  // =============================================

  /// تقديم عرض جديد
  Future<String> submitBid(Bid bid) async {
    final docRef = await _bidsRef(bid.projectId).add(bid.toMap());
    await incrementBidsCount(bid.projectId);
    return docRef.id;
  }

  /// جلب جميع العروض لمشروع معين
  Stream<List<Bid>> getBidsForProject(String projectId) {
    return _bidsRef(projectId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) =>
                    Bid.fromMap(doc.id, doc.data() as Map<String, dynamic>),
              )
              .toList(),
        );
  }

  /// جلب عروض وكيل معين عبر كل المشاريع
  Future<List<Bid>> getAgentBids(String agentId) async {
    final snapshot = await _db
        .collectionGroup('bids')
        .where('agentId', isEqualTo: agentId)
        .orderBy('createdAt', descending: true)
        .get();
    return snapshot.docs.map((doc) => Bid.fromMap(doc.id, doc.data())).toList();
  }

  /// جلب عرض واحد
  Future<Bid?> getBid(String projectId, String bidId) async {
    final doc = await _bidsRef(projectId).doc(bidId).get();
    if (!doc.exists) return null;
    return Bid.fromMap(doc.id, doc.data() as Map<String, dynamic>);
  }

  /// تحديث حالة عرض
  Future<void> updateBidStatus(
    String projectId,
    String bidId,
    BidStatus status,
  ) async {
    await _bidsRef(projectId).doc(bidId).update({
      'status': status.name,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  /// رفض عرض واحد
  Future<void> rejectBid(String projectId, String bidId) async {
    await updateBidStatus(projectId, bidId, BidStatus.rejected);
  }

  /// عدد العروض لمشروع
  Future<int> getBidsCount(String projectId) async {
    final snapshot = await _bidsRef(projectId).count().get();
    return snapshot.count ?? 0;
  }

  /// هل يوجد عرض مقبول لمشروع
  Future<bool> hasAcceptedBid(String projectId) async {
    final snapshot = await _bidsRef(
      projectId,
    ).where('status', isEqualTo: BidStatus.accepted.name).limit(1).get();
    return snapshot.docs.isNotEmpty;
  }

  // =============================================
  // ===== 3. الإشعارات (Notifications) =====
  // =============================================

  /// إنشاء إشعار
  Future<void> createNotification(AppNotification notification) async {
    await _notificationsRef.add(notification.toMap());
  }

  /// إشعار العميل بعرض جديد
  Future<void> notifyClientOfNewBid({
    required String clientId,
    required String projectId,
    required String projectTitle,
    required String agentName,
    required double priceOffer,
  }) async {
    final priceText = priceOffer >= 1000000
        ? '${(priceOffer / 1000000).toStringAsFixed(1)} مليون ريال'
        : '${(priceOffer / 1000).toStringAsFixed(0)} ألف ريال';

    await createNotification(
      AppNotification(
        id: '',
        userId: clientId,
        type: NotificationType.newBid,
        title: 'عرض جديد على مشروعك 📩',
        body:
            'قدّم $agentName عرضاً بقيمة $priceText على مشروع "$projectTitle"',
        projectId: projectId,
        createdAt: DateTime.now(),
      ),
    );
  }

  /// إشعار الوكيل بقبول عرضه
  Future<void> notifyAgentOfAcceptedBid({
    required String agentId,
    required String projectId,
    required String projectTitle,
    required String bidId,
  }) async {
    await createNotification(
      AppNotification(
        id: '',
        userId: agentId,
        type: NotificationType.bidAccepted,
        title: 'تم قبول عرضك! 🎉',
        body: 'تهانينا! تمت ترسية مشروع "$projectTitle" عليك.',
        projectId: projectId,
        bidId: bidId,
        createdAt: DateTime.now(),
      ),
    );
  }

  /// إشعار الوكيل برفض عرضه
  Future<void> notifyAgentOfRejectedBid({
    required String agentId,
    required String projectId,
    required String projectTitle,
    required String bidId,
  }) async {
    await createNotification(
      AppNotification(
        id: '',
        userId: agentId,
        type: NotificationType.bidRejected,
        title: 'تم رفض عرضك',
        body: 'للأسف تم رفض عرضك على مشروع "$projectTitle".',
        projectId: projectId,
        bidId: bidId,
        createdAt: DateTime.now(),
      ),
    );
  }

  /// جلب إشعارات مستخدم معين
  Stream<List<AppNotification>> getUserNotifications(String userId) {
    return _notificationsRef
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .limit(50)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => AppNotification.fromMap(
                  doc.id,
                  doc.data() as Map<String, dynamic>,
                ),
              )
              .toList(),
        );
  }

  /// عدد الإشعارات غير المقروءة
  Stream<int> getUnreadNotificationsCount(String userId) {
    return _notificationsRef
        .where('userId', isEqualTo: userId)
        .where('isRead', isEqualTo: false)
        .snapshots()
        .map((snapshot) => snapshot.size);
  }

  /// تعليم إشعار كمقروء
  Future<void> markNotificationAsRead(String notificationId) async {
    await _notificationsRef.doc(notificationId).update({'isRead': true});
  }

  /// تعليم كل الإشعارات كمقروءة
  Future<void> markAllNotificationsAsRead(String userId) async {
    final snapshot = await _notificationsRef
        .where('userId', isEqualTo: userId)
        .where('isRead', isEqualTo: false)
        .get();

    final batch = _db.batch();
    for (final doc in snapshot.docs) {
      batch.update(doc.reference, {'isRead': true});
    }
    await batch.commit();
  }
}
