import 'package:flutter/foundation.dart';
import '../models/project_model.dart';

class UserProjectsService extends ChangeNotifier {
  // Singleton
  static final UserProjectsService _instance = UserProjectsService._internal();
  factory UserProjectsService() => _instance;
  UserProjectsService._internal();

  final List<Project> _userProjects = [];

  List<Project> get userProjects => List.unmodifiable(_userProjects);
  int get count => _userProjects.length;

  // المشاريع المعتمدة (الموافق عليها إدارياً)
  List<Project> get approvedProjects => _userProjects
      .where((p) => p.approvalStatus == ApprovalStatus.approved)
      .toList();
  int get approvedCount => approvedProjects.length;

  // المشاريع المعلقة (بانتظار الموافقة)
  List<Project> get pendingProjects => _userProjects
      .where((p) => p.approvalStatus == ApprovalStatus.pending)
      .toList();
  int get pendingCount => pendingProjects.length;

  // المشاريع المرفوضة
  List<Project> get rejectedProjects => _userProjects
      .where((p) => p.approvalStatus == ApprovalStatus.rejected)
      .toList();
  int get rejectedCount => rejectedProjects.length;

  void addProject(Project project) {
    _userProjects.insert(0, project);
    notifyListeners();
  }

  void removeProject(String id) {
    _userProjects.removeWhere((p) => p.id == id);
    notifyListeners();
  }

  Project? getProject(String id) {
    try {
      return _userProjects.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  void approveProject(String id) {
    final idx = _userProjects.indexWhere((p) => p.id == id);
    if (idx != -1) {
      _userProjects[idx] = _userProjects[idx].copyWith(
        approvalStatus: ApprovalStatus.approved,
        status: ProjectStatus.open,
        rejectionReason: null,
      );
    }
    notifyListeners();
  }

  void rejectProject(String id, {String? reason}) {
    final idx = _userProjects.indexWhere((p) => p.id == id);
    if (idx != -1) {
      _userProjects[idx] = _userProjects[idx].copyWith(
        approvalStatus: ApprovalStatus.rejected,
        rejectionReason: reason,
      );
    }
    notifyListeners();
  }
}
