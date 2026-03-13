import 'package:flutter/foundation.dart';
import '../models/project_model.dart';
import '../models/bid_model.dart';
import '../models/notification_model.dart';

/// خدمة محلية بديلة عن Firebase (تعمل بدون اتصال)
/// تُستخدم للتطوير والتجربة
class LocalDataService extends ChangeNotifier {
  static final LocalDataService _instance = LocalDataService._internal();
  factory LocalDataService() => _instance;
  LocalDataService._internal() {
    _initSampleData();
  }

  final List<Project> _projects = [];
  final Map<String, List<Bid>> _bids = {}; // projectId -> bids
  final List<AppNotification> _notifications = [];

  // =============================================
  // ===== المشاريع =====
  // =============================================

  List<Project> get allProjects => List.unmodifiable(_projects);

  List<Project> get openProjects =>
      _projects.where((p) => p.status == ProjectStatus.open).toList();

  List<Project> getClientProjects(String clientId) =>
      _projects.where((p) => p.clientId == clientId).toList();

  Project? getProject(String projectId) {
    try {
      return _projects.firstWhere((p) => p.id == projectId);
    } catch (_) {
      return null;
    }
  }

  String addProject(Project project) {
    _projects.insert(0, project);
    notifyListeners();
    return project.id;
  }

  void updateProjectStatus(String projectId, ProjectStatus status) {
    final idx = _projects.indexWhere((p) => p.id == projectId);
    if (idx != -1) {
      _projects[idx] = _projects[idx].copyWith(status: status);
      notifyListeners();
    }
  }

  // =============================================
  // ===== العروض =====
  // =============================================

  List<Bid> getBidsForProject(String projectId) =>
      List.unmodifiable(_bids[projectId] ?? []);

  int getBidCountForProject(String projectId) =>
      (_bids[projectId] ?? []).length;

  bool hasAcceptedBid(String projectId) =>
      (_bids[projectId] ?? []).any((b) => b.isAccepted);

  Bid? getAcceptedBid(String projectId) {
    try {
      return (_bids[projectId] ?? []).firstWhere((b) => b.isAccepted);
    } catch (_) {
      return null;
    }
  }

  String addBid(Bid bid) {
    _bids.putIfAbsent(bid.projectId, () => []);
    _bids[bid.projectId]!.insert(0, bid);

    // زيادة عداد العروض
    final pIdx = _projects.indexWhere((p) => p.id == bid.projectId);
    if (pIdx != -1) {
      _projects[pIdx] = _projects[pIdx].copyWith(
        bidsCount: _projects[pIdx].bidsCount + 1,
      );
    }

    // إنشاء إشعار للعميل
    if (pIdx != -1) {
      final project = _projects[pIdx];
      _addNotification(
        AppNotification(
          id: 'notif_${DateTime.now().millisecondsSinceEpoch}',
          userId: project.clientId,
          type: NotificationType.newBid,
          title: 'عرض جديد على مشروعك 📩',
          body:
              'قدّم ${bid.agentName} عرضاً بقيمة ${bid.priceLabel} على مشروع "${project.title}"',
          projectId: bid.projectId,
          bidId: bid.id,
          createdAt: DateTime.now(),
        ),
      );
    }

    notifyListeners();
    return bid.id;
  }

  /// قبول عرض (ترسية) - يرفض كل العروض الأخرى تلقائياً
  void acceptBid(String projectId, String bidId) {
    final bids = _bids[projectId];
    if (bids == null) return;

    String? agentId;

    for (var i = 0; i < bids.length; i++) {
      if (bids[i].id == bidId) {
        bids[i] = bids[i].copyWith(status: BidStatus.accepted);
        agentId = bids[i].agentId;
      } else if (bids[i].isPending) {
        bids[i] = bids[i].copyWith(status: BidStatus.rejected);

        // إشعار الوكلاء المرفوضين
        final project = getProject(projectId);
        if (project != null) {
          _addNotification(
            AppNotification(
              id: 'notif_rej_${bids[i].id}',
              userId: bids[i].agentId,
              type: NotificationType.bidRejected,
              title: 'تم رفض عرضك',
              body: 'للأسف تم ترسية مشروع "${project.title}" على مقاول آخر.',
              projectId: projectId,
              bidId: bids[i].id,
              createdAt: DateTime.now(),
            ),
          );
        }
      }
    }

    // تحديث حالة المشروع
    final pIdx = _projects.indexWhere((p) => p.id == projectId);
    if (pIdx != -1) {
      _projects[pIdx] = _projects[pIdx].copyWith(
        status: ProjectStatus.inProgress,
        acceptedBidId: bidId,
        acceptedAgentId: agentId,
      );

      // إشعار الوكيل المقبول
      _addNotification(
        AppNotification(
          id: 'notif_acc_$bidId',
          userId: agentId ?? '',
          type: NotificationType.bidAccepted,
          title: 'تم قبول عرضك! 🎉',
          body:
              'تهانينا! تمت ترسية مشروع "${_projects[pIdx].title}" عليك. تواصل مع العميل لبدء التنفيذ.',
          projectId: projectId,
          bidId: bidId,
          createdAt: DateTime.now(),
        ),
      );
    }

    notifyListeners();
  }

  /// رفض عرض واحد
  void rejectBid(String projectId, String bidId) {
    final bids = _bids[projectId];
    if (bids == null) return;

    final idx = bids.indexWhere((b) => b.id == bidId);
    if (idx != -1) {
      bids[idx] = bids[idx].copyWith(status: BidStatus.rejected);

      final project = getProject(projectId);
      if (project != null) {
        _addNotification(
          AppNotification(
            id: 'notif_rej_$bidId',
            userId: bids[idx].agentId,
            type: NotificationType.bidRejected,
            title: 'تم رفض عرضك',
            body:
                'للأسف تم رفض عرضك على مشروع "${project.title}". يمكنك تقديم عروض على مشاريع أخرى.',
            projectId: projectId,
            bidId: bidId,
            createdAt: DateTime.now(),
          ),
        );
      }

      notifyListeners();
    }
  }

  // =============================================
  // ===== الإشعارات =====
  // =============================================

  List<AppNotification> get allNotifications =>
      List.unmodifiable(_notifications);

  List<AppNotification> getNotificationsForUser(String userId) => _notifications
      .where((n) => n.userId == userId || userId.isEmpty)
      .toList();

  int getUnreadCount(String userId) => _notifications
      .where((n) => (n.userId == userId || userId.isEmpty) && !n.isRead)
      .length;

  void _addNotification(AppNotification notification) {
    _notifications.insert(0, notification);
  }

  void markNotificationAsRead(String notificationId) {
    final idx = _notifications.indexWhere((n) => n.id == notificationId);
    if (idx != -1) {
      _notifications[idx] = _notifications[idx].copyWith(isRead: true);
      notifyListeners();
    }
  }

  void markAllNotificationsAsRead(String userId) {
    for (var i = 0; i < _notifications.length; i++) {
      if ((_notifications[i].userId == userId || userId.isEmpty) &&
          !_notifications[i].isRead) {
        _notifications[i] = _notifications[i].copyWith(isRead: true);
      }
    }
    notifyListeners();
  }

  // =============================================
  // ===== بيانات تجريبية =====
  // =============================================

  void _initSampleData() {
    // مشاريع تجريبية
    _projects.addAll([
      Project(
        id: 'proj_1',
        clientId: 'client_1',
        title: 'مطلوب إنشاء فيلا سكنية',
        description:
            'فيلا سكنية حديثة بتصميم عصري في حي الملقا بالرياض. نبحث عن مقاول خبير في بناء الفلل الفاخرة.',
        category: 'بناء',
        propertyType: 'فيلا',
        area: 350,
        floors: 2,
        bedrooms: 4,
        bathrooms: 3,
        livingRooms: 2,
        city: 'الرياض',
        neighborhood: 'حي الملقا',
        budgetMin: 2000000,
        budgetMax: 2500000,
        duration: 'أكثر من سنة',
        images: [
          'https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=800',
        ],
        ownerName: 'سعد العتيبي',
        ownerPhone: '0501234567',
        contactMethod: 'واتساب',
        status: ProjectStatus.open,
        approvalStatus: ApprovalStatus.approved,
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      Project(
        id: 'proj_2',
        clientId: 'client_1',
        title: 'مطلوب بناء عمارة سكنية 4 أدوار',
        description: 'عمارة سكنية 4 طوابق تحتوي 16 شقة في حي النخيل.',
        category: 'بناء',
        propertyType: 'عمارة',
        area: 500,
        floors: 4,
        city: 'الرياض',
        neighborhood: 'حي النخيل',
        budgetMin: 700000,
        budgetMax: 900000,
        duration: '6-12 شهر',
        images: [
          'https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=800',
        ],
        ownerName: 'أحمد محمد',
        ownerPhone: '0559876543',
        contactMethod: 'اتصال',
        status: ProjectStatus.open,
        approvalStatus: ApprovalStatus.approved,
        createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      ),
      Project(
        id: 'proj_3',
        clientId: 'client_2',
        title: 'مطلوب تشطيب شقة من الداخل',
        description: 'شقة تحتاج تشطيب داخلي كامل بأحدث المواصفات.',
        category: 'تشطيب',
        propertyType: 'شقة',
        area: 180,
        bedrooms: 3,
        bathrooms: 2,
        city: 'الرياض',
        neighborhood: 'طريق الملك فهد',
        budgetMin: 100000,
        budgetMax: 150000,
        duration: '1-3 أشهر',
        images: [
          'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=800',
        ],
        ownerName: 'خالد الشمري',
        ownerPhone: '0541112233',
        contactMethod: 'واتساب',
        status: ProjectStatus.open,
        approvalStatus: ApprovalStatus.approved,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      Project(
        id: 'proj_4',
        clientId: 'client_2',
        title: 'مطلوب بناء مسجد حي',
        description: 'بناء مسجد بمساحة 500 متر مربع طابقين.',
        category: 'بناء',
        propertyType: 'أرض',
        area: 500,
        floors: 2,
        city: 'الرياض',
        neighborhood: 'حي العليا',
        budgetMin: 4000000,
        budgetMax: 5500000,
        duration: 'أكثر من سنة',
        images: [
          'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=800',
        ],
        ownerName: 'عبدالله القحطاني',
        ownerPhone: '0512223344',
        contactMethod: 'اتصال',
        status: ProjectStatus.open,
        approvalStatus: ApprovalStatus.approved,
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      Project(
        id: 'proj_5',
        clientId: 'client_1',
        title: 'مطلوب ترميم منزل قديم',
        description:
            'منزل قديم يحتاج ترميم شامل مع الحفاظ على الهوية المعمارية.',
        category: 'ترميم',
        propertyType: 'فيلا',
        area: 280,
        bedrooms: 5,
        bathrooms: 3,
        city: 'الرياض',
        neighborhood: 'حي الياسمين',
        budgetMin: 150000,
        budgetMax: 200000,
        duration: '3-6 أشهر',
        images: [
          'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800',
        ],
        ownerName: 'فهد الدوسري',
        ownerPhone: '0534445566',
        contactMethod: 'واتساب',
        status: ProjectStatus.open,
        approvalStatus: ApprovalStatus.approved,
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
      ),
      Project(
        id: 'proj_6',
        clientId: 'client_3',
        title: 'مطلوب تشطيب فيلا دوبلكس',
        description: 'فيلا دوبلكس تحتاج تشطيب داخلي وخارجي.',
        category: 'تشطيب',
        propertyType: 'دوبلكس',
        area: 450,
        floors: 2,
        bedrooms: 6,
        bathrooms: 4,
        city: 'جدة',
        neighborhood: 'حي الورود',
        budgetMin: 300000,
        budgetMax: 400000,
        duration: '3-6 أشهر',
        images: [
          'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800',
        ],
        ownerName: 'محمد الغامدي',
        ownerPhone: '0567778899',
        contactMethod: 'محادثة داخلية',
        status: ProjectStatus.open,
        approvalStatus: ApprovalStatus.approved,
        createdAt: DateTime.now().subtract(const Duration(days: 4)),
      ),
      Project(
        id: 'proj_7',
        clientId: 'client_3',
        title: 'مطلوب زفلتة أرض سكنية',
        description: 'أرض سكنية بمساحة 600 متر مربع تحتاج زفلتة.',
        category: 'زفلتة',
        propertyType: 'أرض',
        area: 600,
        city: 'الدمام',
        neighborhood: 'حي المروج',
        budgetMin: 80000,
        budgetMax: 100000,
        duration: '1-3 أشهر',
        images: [
          'https://images.unsplash.com/photo-1504307651254-35680f356dfd?w=800',
        ],
        ownerName: 'ناصر الحربي',
        ownerPhone: '0543216789',
        contactMethod: 'واتساب',
        status: ProjectStatus.open,
        approvalStatus: ApprovalStatus.approved,
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
      Project(
        id: 'proj_8',
        clientId: 'client_1',
        title: 'مطلوب بناء استراحة خاصة',
        description: 'استراحة خاصة مع مسبح وحديقة.',
        category: 'بناء',
        propertyType: 'استراحة',
        area: 200,
        bedrooms: 3,
        bathrooms: 2,
        city: 'الرياض',
        neighborhood: 'طريق الدمام',
        budgetMin: 400000,
        budgetMax: 500000,
        duration: '6-12 شهر',
        images: [
          'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?w=800',
        ],
        ownerName: 'تركي السبيعي',
        ownerPhone: '0556667788',
        contactMethod: 'اتصال',
        status: ProjectStatus.open,
        approvalStatus: ApprovalStatus.approved,
        createdAt: DateTime.now().subtract(const Duration(days: 7)),
      ),
    ]);

    // عروض تجريبية
    _bids['proj_1'] = [
      Bid(
        id: 'bid_1',
        projectId: 'proj_1',
        agentId: 'agent_1',
        agentName: 'مؤسسة البنيان للمقاولات',
        agentPhone: '0551234567',
        specialty: 'بناء فلل وقصور',
        companyName: 'مؤسسة البنيان',
        priceOffer: 2300000,
        executionTime: '14 شهر',
        coverLetter:
            'نملك خبرة 15 سنة في بناء الفلل السكنية الفاخرة. نقدم ضمان 10 سنوات على الهيكل الإنشائي وجودة تشطيب عالية المستوى.',
        rating: 4.8,
        completedProjects: 47,
        yearsExperience: 15,
        createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      ),
      Bid(
        id: 'bid_2',
        projectId: 'proj_1',
        agentId: 'agent_2',
        agentName: 'شركة الرياض للإعمار',
        agentPhone: '0559876543',
        specialty: 'بناء فلل ومجمعات',
        companyName: 'شركة الرياض للإعمار',
        priceOffer: 2450000,
        executionTime: '12 شهر',
        coverLetter:
            'شركة مصنفة من الدرجة الأولى. ننجز المشروع في 12 شهر مع التزام كامل بالمواصفات. نوفر تقارير تقدم أسبوعية.',
        rating: 4.6,
        completedProjects: 82,
        yearsExperience: 20,
        createdAt: DateTime.now().subtract(const Duration(hours: 8)),
      ),
      Bid(
        id: 'bid_3',
        projectId: 'proj_1',
        agentId: 'agent_3',
        agentName: 'مقاولات أبو سلمان',
        agentPhone: '0543216789',
        specialty: 'بناء عام',
        companyName: 'مقاولات أبو سلمان',
        priceOffer: 2150000,
        executionTime: '16 شهر',
        coverLetter:
            'نقدم أفضل سعر مع جودة ممتازة. لدينا طاقم عمالة مدرب وخبرة في تنفيذ المشاريع السكنية.',
        rating: 4.3,
        completedProjects: 23,
        yearsExperience: 8,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ];

    _bids['proj_2'] = [
      Bid(
        id: 'bid_4',
        projectId: 'proj_2',
        agentId: 'agent_4',
        agentName: 'شركة النخبة للبناء',
        agentPhone: '0561112233',
        specialty: 'بناء عمائر سكنية',
        companyName: 'شركة النخبة',
        priceOffer: 820000,
        executionTime: '10 أشهر',
        coverLetter:
            'متخصصون في بناء العمائر السكنية. نقدم تصاميم عصرية وتشطيبات ممتازة.',
        rating: 4.7,
        completedProjects: 35,
        yearsExperience: 12,
        createdAt: DateTime.now().subtract(const Duration(hours: 6)),
      ),
      Bid(
        id: 'bid_5',
        projectId: 'proj_2',
        agentId: 'agent_5',
        agentName: 'مؤسسة الصرح للمقاولات',
        agentPhone: '0574445566',
        specialty: 'بناء تجاري وسكني',
        companyName: 'مؤسسة الصرح',
        priceOffer: 780000,
        executionTime: '11 شهر',
        coverLetter:
            'خبرة واسعة في بناء العمائر. ملتزمون بالجدول الزمني والميزانية.',
        rating: 4.4,
        completedProjects: 28,
        yearsExperience: 10,
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
    ];

    _bids['proj_3'] = [
      Bid(
        id: 'bid_6',
        projectId: 'proj_3',
        agentId: 'agent_6',
        agentName: 'التميز للتشطيبات',
        agentPhone: '0587776655',
        specialty: 'تشطيب داخلي',
        companyName: 'التميز للتشطيبات',
        priceOffer: 105000,
        executionTime: '45 يوم',
        coverLetter:
            'متخصصون في التشطيبات الداخلية الفاخرة. نوفر تصاميم 3D قبل البدء.',
        rating: 4.9,
        completedProjects: 120,
        yearsExperience: 11,
        createdAt: DateTime.now().subtract(const Duration(hours: 12)),
      ),
    ];

    _bids['proj_5'] = [
      Bid(
        id: 'bid_7',
        projectId: 'proj_5',
        agentId: 'agent_7',
        agentName: 'ورشة الإتقان',
        agentPhone: '0533334444',
        specialty: 'ترميم وصيانة',
        companyName: 'ورشة الإتقان',
        priceOffer: 160000,
        executionTime: '3 أشهر',
        coverLetter:
            'خبرة طويلة في ترميم المنازل القديمة. نحافظ على الهوية المعمارية.',
        rating: 4.5,
        completedProjects: 65,
        yearsExperience: 14,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      Bid(
        id: 'bid_8',
        projectId: 'proj_5',
        agentId: 'agent_8',
        agentName: 'مقاولات التجديد',
        agentPhone: '0522221111',
        specialty: 'ترميم وتجديد',
        companyName: 'مقاولات التجديد',
        priceOffer: 175000,
        executionTime: '2.5 شهر',
        coverLetter: 'نقدم حلول ترميم شاملة تشمل الكهرباء والسباكة والتشطيبات.',
        rating: 4.2,
        completedProjects: 41,
        yearsExperience: 9,
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
      ),
    ];

    // إشعارات تجريبية
    _notifications.addAll([
      AppNotification(
        id: 'notif_1',
        userId: 'client_1',
        type: NotificationType.newBid,
        title: 'عرض جديد على مشروعك 📩',
        body:
            'قدّم مؤسسة البنيان للمقاولات عرضاً بقيمة 2.3 مليون ريال على مشروع "إنشاء فيلا سكنية"',
        projectId: 'proj_1',
        bidId: 'bid_1',
        isRead: false,
        createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      ),
      AppNotification(
        id: 'notif_2',
        userId: 'client_1',
        type: NotificationType.newBid,
        title: 'عرض جديد على مشروعك 📩',
        body:
            'قدّم شركة الرياض للإعمار عرضاً بقيمة 2.5 مليون ريال على مشروع "إنشاء فيلا سكنية"',
        projectId: 'proj_1',
        bidId: 'bid_2',
        isRead: false,
        createdAt: DateTime.now().subtract(const Duration(hours: 8)),
      ),
      AppNotification(
        id: 'notif_3',
        userId: 'client_1',
        type: NotificationType.newBid,
        title: 'عرض جديد على مشروعك 📩',
        body:
            'قدّم مقاولات أبو سلمان عرضاً بقيمة 2.2 مليون ريال على مشروع "إنشاء فيلا سكنية"',
        projectId: 'proj_1',
        bidId: 'bid_3',
        isRead: true,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      AppNotification(
        id: 'notif_4',
        userId: '',
        type: NotificationType.system,
        title: 'مرحباً بك في عقاري! 🏠',
        body:
            'يمكنك الآن إنشاء مشروع جديد أو تصفح المشاريع المتاحة وتقديم عرضك.',
        createdAt: DateTime.now().subtract(const Duration(days: 7)),
        isRead: true,
      ),
    ]);
  }
}
