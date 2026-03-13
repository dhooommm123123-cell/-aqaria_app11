import 'package:flutter/foundation.dart';
import '../models/property_model.dart';

class UserAdsService extends ChangeNotifier {
  // Singleton
  static final UserAdsService _instance = UserAdsService._internal();
  factory UserAdsService() => _instance;
  UserAdsService._internal();

  final List<Property> _userAds = [];

  List<Property> get userAds => List.unmodifiable(_userAds);
  int get count => _userAds.length;

  // الإعلانات المعتمدة فقط (تظهر للجميع)
  List<Property> get approvedAds => _userAds.where((p) => p.adStatus == AdStatus.approved).toList();
  int get approvedCount => approvedAds.length;

  // الإعلانات المعلقة (تنتظر الموافقة)
  List<Property> get pendingAds => _userAds.where((p) => p.adStatus == AdStatus.pending).toList();
  int get pendingCount => pendingAds.length;

  // الإعلانات المرفوضة
  List<Property> get rejectedAds => _userAds.where((p) => p.adStatus == AdStatus.rejected).toList();
  int get rejectedCount => rejectedAds.length;

  void addAd(Property property) {
    _userAds.insert(0, property); // newest first
    notifyListeners();
  }

  void removeAd(String id) {
    _userAds.removeWhere((p) => p.id == id);
    notifyListeners();
  }

  Property? getAd(String id) {
    try {
      return _userAds.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  // موافقة على الإعلان
  void approveAd(String id) {
    final idx = _userAds.indexWhere((p) => p.id == id);
    if (idx != -1) {
      _userAds[idx].adStatus = AdStatus.approved;
      _userAds[idx].rejectionReason = null;
    }
    notifyListeners();
  }

  // رفض الإعلان
  void rejectAd(String id, {String? reason}) {
    final idx = _userAds.indexWhere((p) => p.id == id);
    if (idx != -1) {
      _userAds[idx].adStatus = AdStatus.rejected;
      _userAds[idx].rejectionReason = reason;
    }
    notifyListeners();
  }
}
