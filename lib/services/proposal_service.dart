import 'package:flutter/foundation.dart';
import '../models/bid_model.dart';

class ProposalService extends ChangeNotifier {
  // Singleton
  static final ProposalService _instance = ProposalService._internal();
  factory ProposalService() => _instance;
  ProposalService._internal() {
    _initSampleBids();
  }

  final List<Bid> _bids = [];

  List<Bid> get allBids => List.unmodifiable(_bids);

  /// عروض مشروع معين
  List<Bid> getBidsForProject(String projectId) =>
      _bids.where((b) => b.projectId == projectId).toList();

  /// عدد العروض لمشروع معين
  int getBidCountForProject(String projectId) =>
      _bids.where((b) => b.projectId == projectId).length;

  /// عروض مقاول معين
  List<Bid> getBidsByAgent(String agentName) =>
      _bids.where((b) => b.agentName == agentName).toList();

  /// إضافة عرض
  void addBid(Bid bid) {
    _bids.insert(0, bid);
    notifyListeners();
  }

  /// حذف عرض
  void removeBid(String bidId) {
    _bids.removeWhere((b) => b.id == bidId);
    notifyListeners();
  }

  /// قبول عرض (ترسية)
  void acceptBid(String bidId) {
    final idx = _bids.indexWhere((b) => b.id == bidId);
    if (idx != -1) {
      final projectId = _bids[idx].projectId;
      _bids[idx] = _bids[idx].copyWith(status: BidStatus.accepted);
      // رفض باقي العروض تلقائياً
      for (var i = 0; i < _bids.length; i++) {
        if (_bids[i].projectId == projectId && _bids[i].id != bidId) {
          _bids[i] = _bids[i].copyWith(status: BidStatus.rejected);
        }
      }
      notifyListeners();
    }
  }

  /// رفض عرض
  void rejectBid(String bidId) {
    final idx = _bids.indexWhere((b) => b.id == bidId);
    if (idx != -1) {
      _bids[idx] = _bids[idx].copyWith(status: BidStatus.rejected);
      notifyListeners();
    }
  }

  /// هل يوجد عرض مقبول لمشروع
  bool hasAcceptedBid(String projectId) => _bids.any(
    (b) => b.projectId == projectId && b.status == BidStatus.accepted,
  );

  /// الحصول على العرض المقبول
  Bid? getAcceptedBid(String projectId) {
    try {
      return _bids.firstWhere(
        (b) => b.projectId == projectId && b.status == BidStatus.accepted,
      );
    } catch (_) {
      return null;
    }
  }

  // ===== بيانات تجريبية =====
  void _initSampleBids() {
    _bids.addAll([
      // عروض لمشروع "إنشاء فيلا سكنية" (index 0)
      Bid(
        id: 'bid_1',
        projectId: 'static_0',
        agentName: 'مؤسسة البنيان للمقاولات',
        agentPhone: '0551234567',
        specialty: 'بناء فلل وقصور',
        companyName: 'مؤسسة البنيان',
        priceOffer: 2300000,
        executionTime: '14 شهر',
        coverLetter:
            'نملك خبرة 15 سنة في بناء الفلل السكنية الفاخرة. نقدم ضمان 10 سنوات على الهيكل الإنشائي وجودة تشطيب عالية المستوى. لدينا فريق هندسي متخصص وأعمال سابقة مميزة.',
        rating: 4.8,
        completedProjects: 47,
        yearsExperience: 15,
        createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      ),
      Bid(
        id: 'bid_2',
        projectId: 'static_0',
        agentName: 'شركة الرياض للإعمار',
        agentPhone: '0559876543',
        specialty: 'بناء فلل ومجمعات',
        companyName: 'شركة الرياض للإعمار',
        priceOffer: 2450000,
        executionTime: '12 شهر',
        coverLetter:
            'شركة مصنفة من الدرجة الأولى. ننجز المشروع في 12 شهر مع التزام كامل بالمواصفات. نوفر تقارير تقدم أسبوعية وإشراف هندسي على مدار الساعة.',
        rating: 4.6,
        completedProjects: 82,
        yearsExperience: 20,
        createdAt: DateTime.now().subtract(const Duration(hours: 8)),
      ),
      Bid(
        id: 'bid_3',
        projectId: 'static_0',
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

      // عروض لمشروع "بناء عمارة" (index 1)
      Bid(
        id: 'bid_4',
        projectId: 'static_1',
        agentName: 'شركة النخبة للبناء',
        agentPhone: '0561112233',
        specialty: 'بناء عمائر سكنية',
        companyName: 'شركة النخبة',
        priceOffer: 820000,
        executionTime: '10 أشهر',
        coverLetter:
            'متخصصون في بناء العمائر السكنية. نقدم تصاميم عصرية وتشطيبات ممتازة مع الالتزام بأعلى معايير السلامة.',
        rating: 4.7,
        completedProjects: 35,
        yearsExperience: 12,
        createdAt: DateTime.now().subtract(const Duration(hours: 6)),
      ),
      Bid(
        id: 'bid_5',
        projectId: 'static_1',
        agentName: 'مؤسسة الصرح للمقاولات',
        agentPhone: '0574445566',
        specialty: 'بناء تجاري وسكني',
        companyName: 'مؤسسة الصرح',
        priceOffer: 780000,
        executionTime: '11 شهر',
        coverLetter:
            'خبرة واسعة في بناء العمائر السكنية والتجارية. ملتزمون بالجدول الزمني والميزانية المحددة.',
        rating: 4.4,
        completedProjects: 28,
        yearsExperience: 10,
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      ),

      // عرض لمشروع "تشطيب شقة" (index 2)
      Bid(
        id: 'bid_6',
        projectId: 'static_2',
        agentName: 'التميز للتشطيبات',
        agentPhone: '0587776655',
        specialty: 'تشطيب داخلي',
        companyName: 'التميز للتشطيبات',
        priceOffer: 105000,
        executionTime: '45 يوم',
        coverLetter:
            'متخصصون في التشطيبات الداخلية الفاخرة. نوفر تصاميم 3D قبل البدء ومتابعة يومية لسير العمل.',
        rating: 4.9,
        completedProjects: 120,
        yearsExperience: 11,
        createdAt: DateTime.now().subtract(const Duration(hours: 12)),
      ),

      // عروض لمشروع "ترميم منزل قديم" (index 4)
      Bid(
        id: 'bid_7',
        projectId: 'static_4',
        agentName: 'ورشة الإتقان',
        agentPhone: '0533334444',
        specialty: 'ترميم وصيانة',
        companyName: 'ورشة الإتقان',
        priceOffer: 160000,
        executionTime: '3 أشهر',
        coverLetter:
            'خبرة طويلة في ترميم المنازل القديمة. نحافظ على الهوية المعمارية مع تحديث البنية التحتية بالكامل.',
        rating: 4.5,
        completedProjects: 65,
        yearsExperience: 14,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      Bid(
        id: 'bid_8',
        projectId: 'static_4',
        agentName: 'مقاولات التجديد',
        agentPhone: '0522221111',
        specialty: 'ترميم وتجديد',
        companyName: 'مقاولات التجديد',
        priceOffer: 175000,
        executionTime: '2.5 شهر',
        coverLetter:
            'نقدم حلول ترميم شاملة تشمل الكهرباء والسباكة والتشطيبات. فريق متخصص وأسعار تنافسية.',
        rating: 4.2,
        completedProjects: 41,
        yearsExperience: 9,
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
      ),
    ]);
  }
}
