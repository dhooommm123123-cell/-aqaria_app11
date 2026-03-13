import 'package:flutter/foundation.dart';

/// خدمة بيانات مشتركة بين التطبيق ولوحة التحكم
/// تُستخدم كوسيط لنقل البيانات بين الطرفين
class AdminDataService extends ChangeNotifier {
  // Singleton
  static final AdminDataService _instance = AdminDataService._internal();
  factory AdminDataService() => _instance;
  AdminDataService._internal() {
    _initSampleData();
  }

  // ======================== العملاء ========================
  final List<AppUser> _users = [];
  List<AppUser> get users => List.unmodifiable(_users);
  int get totalUsers => _users.length;
  int get activeUsers => _users.where((u) => u.status == UserStatus.active).length;
  int get pendingUsers => _users.where((u) => u.status == UserStatus.pending).length;
  int get blockedUsers => _users.where((u) => u.status == UserStatus.blocked).length;
  int get newUsersThisMonth {
    final now = DateTime.now();
    return _users.where((u) => u.joinDate.month == now.month && u.joinDate.year == now.year).length;
  }

  void addUser(AppUser user) {
    _users.insert(0, user);
    _addActivity(ActivityItem(
      title: 'عميل جديد',
      description: '${user.name} سجل في التطبيق',
      time: DateTime.now(),
      type: ActivityType.newUser,
    ));
    notifyListeners();
  }

  void updateUserStatus(String userId, UserStatus status) {
    final idx = _users.indexWhere((u) => u.id == userId);
    if (idx != -1) {
      _users[idx] = _users[idx].copyWith(status: status);
      _addActivity(ActivityItem(
        title: status == UserStatus.blocked ? 'تم حظر عميل' : 'تحديث حالة عميل',
        description: 'تم تحديث حالة ${_users[idx].name} إلى ${status.label}',
        time: DateTime.now(),
        type: ActivityType.userUpdate,
      ));
      notifyListeners();
    }
  }

  void deleteUser(String userId) {
    final user = _users.firstWhere((u) => u.id == userId, orElse: () => throw Exception('User not found'));
    _users.removeWhere((u) => u.id == userId);
    _addActivity(ActivityItem(
      title: 'حذف عميل',
      description: 'تم حذف حساب ${user.name}',
      time: DateTime.now(),
      type: ActivityType.userUpdate,
    ));
    notifyListeners();
  }

  AppUser? getUser(String userId) {
    try {
      return _users.firstWhere((u) => u.id == userId);
    } catch (_) {
      return null;
    }
  }

  // ======================== الوكلاء ========================
  final List<Agent> _agents = [];
  List<Agent> get agents => List.unmodifiable(_agents);
  int get totalAgents => _agents.length;
  int get activeAgents => _agents.where((a) => a.status == AgentStatus.active).length;
  int get pendingAgents => _agents.where((a) => a.status == AgentStatus.pending).length;
  int get rejectedAgents => _agents.where((a) => a.status == AgentStatus.rejected).length;

  void addAgent(Agent agent) {
    _agents.insert(0, agent);
    _addActivity(ActivityItem(
      title: 'وكيل جديد',
      description: '${agent.name} - ${agent.company} تقدم بطلب تسجيل',
      time: DateTime.now(),
      type: ActivityType.newAgent,
    ));
    notifyListeners();
  }

  void updateAgentStatus(String agentId, AgentStatus status) {
    final idx = _agents.indexWhere((a) => a.id == agentId);
    if (idx != -1) {
      _agents[idx] = _agents[idx].copyWith(status: status);
      notifyListeners();
    }
  }

  // ======================== الموظفين ========================
  final List<Employee> _employees = [];
  List<Employee> get employees => List.unmodifiable(_employees);
  List<Employee> get supervisors => _employees.where((e) => e.type == EmployeeType.supervisor).toList();
  List<Employee> get monitors => _employees.where((e) => e.type == EmployeeType.monitor).toList();
  int get onlineEmployees => _employees.where((e) => e.isOnline).length;

  void addEmployee(Employee emp) {
    _employees.insert(0, emp);
    notifyListeners();
  }

  void updateEmployeeOnlineStatus(String empId, bool isOnline) {
    final idx = _employees.indexWhere((e) => e.id == empId);
    if (idx != -1) {
      _employees[idx] = _employees[idx].copyWith(isOnline: isOnline);
      notifyListeners();
    }
  }

  // ======================== البلاغات ========================
  final List<Report> _reports = [];
  List<Report> get reports => List.unmodifiable(_reports);
  int get activeReports => _reports.where((r) => r.status == ReportStatus.open).length;
  int get resolvedReports => _reports.where((r) => r.status == ReportStatus.resolved).length;

  void addReport(Report report) {
    _reports.insert(0, report);
    _addActivity(ActivityItem(
      title: 'بلاغ جديد',
      description: report.description,
      time: DateTime.now(),
      type: ActivityType.newReport,
    ));
    notifyListeners();
  }

  void resolveReport(String reportId) {
    final idx = _reports.indexWhere((r) => r.id == reportId);
    if (idx != -1) {
      _reports[idx] = _reports[idx].copyWith(status: ReportStatus.resolved);
      notifyListeners();
    }
  }

  // ======================== الإيرادات ========================
  final List<RevenueEntry> _revenues = [];
  List<RevenueEntry> get revenues => List.unmodifiable(_revenues);
  double get totalRevenue => _revenues.fold(0, (sum, r) => sum + r.amount);
  double get monthlyRevenue {
    final now = DateTime.now();
    return _revenues
        .where((r) => r.date.month == now.month && r.date.year == now.year)
        .fold(0, (sum, r) => sum + r.amount);
  }

  void addRevenue(RevenueEntry entry) {
    _revenues.insert(0, entry);
    notifyListeners();
  }

  // ======================== سجل النشاطات ========================
  final List<ActivityItem> _activities = [];
  List<ActivityItem> get activities => List.unmodifiable(_activities);
  List<ActivityItem> get recentActivities => _activities.take(20).toList();

  void _addActivity(ActivityItem activity) {
    _activities.insert(0, activity);
  }

  // ======================== الإحصائيات العامة ========================
  Map<String, dynamic> get dashboardStats => {
    'totalUsers': totalUsers,
    'activeUsers': activeUsers,
    'newUsersThisMonth': newUsersThisMonth,
    'totalAgents': totalAgents,
    'activeAgents': activeAgents,
    'totalRevenue': totalRevenue,
    'monthlyRevenue': monthlyRevenue,
    'activeReports': activeReports,
    'totalEmployees': _employees.length,
    'onlineEmployees': onlineEmployees,
  };

  // ======================== تواصل معنا (شكاوى/استفسارات/اقتراحات) ========================
  final List<ContactMessage> _contactMessages = [];
  List<ContactMessage> get contactMessages => List.unmodifiable(_contactMessages);
  int get unreadMessages => _contactMessages.where((m) => !m.isRead).length;

  void addContactMessage(ContactMessage msg) {
    _contactMessages.insert(0, msg);
    _addActivity(ActivityItem(
      title: msg.type == ContactType.complaint ? 'شكوى جديدة' : msg.type == ContactType.inquiry ? 'استفسار جديد' : 'اقتراح جديد',
      description: '${msg.senderName}: ${msg.message}',
      time: DateTime.now(),
      type: ActivityType.newMessage,
    ));
    notifyListeners();
  }

  void markMessageAsRead(String msgId) {
    final idx = _contactMessages.indexWhere((m) => m.id == msgId);
    if (idx != -1) {
      _contactMessages[idx] = _contactMessages[idx].copyWith(isRead: true);
      notifyListeners();
    }
  }

  // ======================== بيانات تجريبية ========================
  void _initSampleData() {
    // عملاء
    _users.addAll([
      AppUser(id: 'u1', name: 'خالد بن محمد', email: 'khaled@example.com', phone: '0512345678', status: UserStatus.active, joinDate: DateTime(2024, 7, 12), propertiesCount: 12),
      AppUser(id: 'u2', name: 'سارة المحطاني', email: 'sara@example.com', phone: '0523456789', status: UserStatus.active, joinDate: DateTime(2024, 5, 3), propertiesCount: 5),
      AppUser(id: 'u3', name: 'عبدالعزيز العتيبي', email: 'aziz@example.com', phone: '0534567890', status: UserStatus.blocked, joinDate: DateTime(2024, 4, 24), propertiesCount: 0),
      AppUser(id: 'u4', name: 'ليلى الشتري', email: 'layla@example.com', phone: '0545678901', status: UserStatus.active, joinDate: DateTime(2024, 4, 15), propertiesCount: 21),
      AppUser(id: 'u5', name: 'محمد العلي', email: 'mohammed@example.com', phone: '0556789012', status: UserStatus.active, joinDate: DateTime(2024, 3, 10), propertiesCount: 8),
      AppUser(id: 'u6', name: 'نورة الشمري', email: 'noura@example.com', phone: '0567890123', status: UserStatus.pending, joinDate: DateTime(2024, 2, 28), propertiesCount: 0),
      AppUser(id: 'u7', name: 'فهد الدوسري', email: 'fahad@example.com', phone: '0578901234', status: UserStatus.active, joinDate: DateTime(2024, 1, 15), propertiesCount: 15),
      AppUser(id: 'u8', name: 'ريم الحربي', email: 'reem@example.com', phone: '0589012345', status: UserStatus.blocked, joinDate: DateTime(2024, 1, 1), propertiesCount: 3),
    ]);

    // وكلاء
    _agents.addAll([
      Agent(id: 'a1', name: 'عبدالرحمن الشهري', email: 'ar.shahri@example.com', phone: '0512345678', company: 'مؤسسة العقارات الذهبية', status: AgentStatus.active, joinDate: DateTime(2023, 5, 12), propertiesCount: 42, specialization: 'مطور عقاري'),
      Agent(id: 'a2', name: 'سعاد المالكي', email: 'suad@example.com', phone: '0523456789', company: 'شركة بيوت المميزة', status: AgentStatus.active, joinDate: DateTime(2024, 6, 1), propertiesCount: 18, specialization: 'وسيط عقاري'),
      Agent(id: 'a3', name: 'فارس الحريص', email: 'faris@example.com', phone: '0534567890', company: 'مكتب الفارس العقاري', status: AgentStatus.pending, joinDate: DateTime(2024, 3, 20), propertiesCount: 5, specialization: 'وسيط عقاري'),
      Agent(id: 'a4', name: 'داوود السالم', email: 'dawood@example.com', phone: '0545678901', company: 'مجموعة السالم للعقارات', status: AgentStatus.active, joinDate: DateTime(2023, 9, 11), propertiesCount: 158, specialization: 'مطور عقاري'),
      Agent(id: 'a5', name: 'عون السعدي', email: 'awn@example.com', phone: '0511376789', company: 'شركة المسكن المريح', status: AgentStatus.rejected, joinDate: DateTime(2023, 12, 30), propertiesCount: 78, specialization: 'مدير مشاريع'),
    ]);

    // موظفين
    _employees.addAll([
      Employee(id: 'e1', name: 'أحمد العمراني', email: 'ahmed@aqarati.com', role: 'مشرف عام', type: EmployeeType.supervisor, isOnline: true, description: 'إدارة الإعلانات والعقارات', tasksHandled: 28, rating: 4.8),
      Employee(id: 'e2', name: 'سلطان المطيري', email: 'sultan@aqarati.com', role: 'مشرف القسم التقني', type: EmployeeType.supervisor, isOnline: true, description: 'الدعم الفني وإدارة النظام', tasksHandled: 15, rating: 4.6),
      Employee(id: 'e3', name: 'نورة الحربي', email: 'noura.h@aqarati.com', role: 'مشرفة خدمة العملاء', type: EmployeeType.supervisor, isOnline: true, description: 'إدارة فريق خدمة العملاء', tasksHandled: 42, rating: 4.9),
      Employee(id: 'e4', name: 'عبدالله القحطاني', email: 'abdullah@aqarati.com', role: 'مشرف المبيعات', type: EmployeeType.supervisor, isOnline: false, description: 'إدارة فريق المبيعات', tasksHandled: 35, rating: 4.5),
      Employee(id: 'e5', name: 'مريم الدوسري', email: 'mariam@aqarati.com', role: 'مراقب اتصالات', type: EmployeeType.monitor, isOnline: true, description: 'مراقبة اتصالات العملاء', tasksHandled: 156, rating: 4.7),
      Employee(id: 'e6', name: 'فيصل الشهراني', email: 'faisal@aqarati.com', role: 'مراقب استفسارات', type: EmployeeType.monitor, isOnline: true, description: 'الرد على استفسارات العملاء', tasksHandled: 203, rating: 4.8),
      Employee(id: 'e7', name: 'هند العتيبي', email: 'hind@aqarati.com', role: 'مراقب شكاوى', type: EmployeeType.monitor, isOnline: true, description: 'معالجة شكاوى العملاء', tasksHandled: 89, rating: 4.4),
      Employee(id: 'e8', name: 'خالد الزهراني', email: 'khalid.z@aqarati.com', role: 'مراقب اتصالات', type: EmployeeType.monitor, isOnline: false, description: 'مراقبة اتصالات العملاء الواردة', tasksHandled: 178, rating: 4.6),
      Employee(id: 'e9', name: 'سارة المالكي', email: 'sara.m@aqarati.com', role: 'مراقب استفسارات', type: EmployeeType.monitor, isOnline: true, description: 'الرد على الاستفسارات', tasksHandled: 245, rating: 4.9),
      Employee(id: 'e10', name: 'ياسر الغامدي', email: 'yaser@aqarati.com', role: 'مراقب شكاوى', type: EmployeeType.monitor, isOnline: false, description: 'معالجة الشكاوى', tasksHandled: 67, rating: 4.3),
    ]);

    // بلاغات
    _reports.addAll([
      Report(id: 'r1', title: 'إعلان مخالف', description: 'بلاغ على إعلان يحتوي على معلومات مضللة', reporterId: 'u1', status: ReportStatus.open, createdAt: DateTime.now().subtract(const Duration(hours: 3))),
      Report(id: 'r2', title: 'حساب مشبوه', description: 'حساب يرسل رسائل مزعجة للمستخدمين', reporterId: 'u2', status: ReportStatus.open, createdAt: DateTime.now().subtract(const Duration(hours: 8))),
      Report(id: 'r3', title: 'صور غير مناسبة', description: 'إعلان يحتوي على صور غير مناسبة', reporterId: 'u4', status: ReportStatus.resolved, createdAt: DateTime.now().subtract(const Duration(days: 2))),
    ]);

    // إيرادات
    _revenues.addAll([
      RevenueEntry(id: 'rev1', description: 'اشتراك باقة مميزة', amount: 500, date: DateTime.now().subtract(const Duration(hours: 1)), userId: 'u1'),
      RevenueEntry(id: 'rev2', description: 'إعلان مميز', amount: 200, date: DateTime.now().subtract(const Duration(hours: 5)), userId: 'u2'),
      RevenueEntry(id: 'rev3', description: 'اشتراك وكيل', amount: 1500, date: DateTime.now().subtract(const Duration(days: 1)), userId: 'a1'),
      RevenueEntry(id: 'rev4', description: 'ترقية إعلان', amount: 150, date: DateTime.now().subtract(const Duration(days: 2)), userId: 'u4'),
    ]);

    // نشاطات
    _activities.addAll([
      ActivityItem(title: 'عميل جديد', description: 'محمد العلي سجل في التطبيق', time: DateTime.now().subtract(const Duration(minutes: 5)), type: ActivityType.newUser),
      ActivityItem(title: 'إعلان جديد', description: 'تم نشر إعلان فيلا في حي النخيل', time: DateTime.now().subtract(const Duration(minutes: 15)), type: ActivityType.newAd),
      ActivityItem(title: 'اشتراك جديد', description: 'سارة اشتركت في الباقة المميزة', time: DateTime.now().subtract(const Duration(hours: 1)), type: ActivityType.newSubscription),
      ActivityItem(title: 'بلاغ جديد', description: 'بلاغ على إعلان مخالف', time: DateTime.now().subtract(const Duration(hours: 3)), type: ActivityType.newReport),
    ]);

    // رسائل تواصل
    _contactMessages.addAll([
      ContactMessage(id: 'cm1', senderName: 'خالد بن محمد', senderEmail: 'khaled@example.com', message: 'لماذا لا يظهر إعلاني في البحث؟', type: ContactType.inquiry, createdAt: DateTime.now().subtract(const Duration(hours: 2)), isRead: false),
      ContactMessage(id: 'cm2', senderName: 'ليلى الشتري', senderEmail: 'layla@example.com', message: 'أقترح إضافة خاصية المقارنة بين العقارات', type: ContactType.suggestion, createdAt: DateTime.now().subtract(const Duration(hours: 5)), isRead: false),
      ContactMessage(id: 'cm3', senderName: 'فهد الدوسري', senderEmail: 'fahad@example.com', message: 'تم خصم مبلغ بدون سبب واضح', type: ContactType.complaint, createdAt: DateTime.now().subtract(const Duration(days: 1)), isRead: true),
    ]);
  }
}

// ======================== النماذج ========================

enum UserStatus { active, pending, blocked }
extension UserStatusExt on UserStatus {
  String get label {
    switch (this) {
      case UserStatus.active: return 'نشط';
      case UserStatus.pending: return 'منتظر';
      case UserStatus.blocked: return 'موقوف';
    }
  }
}

class AppUser {
  final String id, name, email, phone;
  final UserStatus status;
  final DateTime joinDate;
  final int propertiesCount;

  const AppUser({required this.id, required this.name, required this.email, required this.phone, required this.status, required this.joinDate, required this.propertiesCount});

  AppUser copyWith({String? name, String? email, String? phone, UserStatus? status, int? propertiesCount}) {
    return AppUser(id: id, name: name ?? this.name, email: email ?? this.email, phone: phone ?? this.phone, status: status ?? this.status, joinDate: joinDate, propertiesCount: propertiesCount ?? this.propertiesCount);
  }
}

enum AgentStatus { active, pending, rejected }

class Agent {
  final String id, name, email, phone, company, specialization;
  final AgentStatus status;
  final DateTime joinDate;
  final int propertiesCount;

  const Agent({required this.id, required this.name, required this.email, required this.phone, required this.company, required this.status, required this.joinDate, required this.propertiesCount, required this.specialization});

  Agent copyWith({AgentStatus? status}) {
    return Agent(id: id, name: name, email: email, phone: phone, company: company, status: status ?? this.status, joinDate: joinDate, propertiesCount: propertiesCount, specialization: specialization);
  }
}

enum EmployeeType { supervisor, monitor }

class Employee {
  final String id, name, email, role, description;
  final EmployeeType type;
  final bool isOnline;
  final int tasksHandled;
  final double rating;

  const Employee({required this.id, required this.name, required this.email, required this.role, required this.type, required this.isOnline, required this.description, required this.tasksHandled, required this.rating});

  Employee copyWith({bool? isOnline, String? role}) {
    return Employee(id: id, name: name, email: email, role: role ?? this.role, type: type, isOnline: isOnline ?? this.isOnline, description: description, tasksHandled: tasksHandled, rating: rating);
  }
}

enum ReportStatus { open, inProgress, resolved }

class Report {
  final String id, title, description, reporterId;
  final ReportStatus status;
  final DateTime createdAt;

  const Report({required this.id, required this.title, required this.description, required this.reporterId, required this.status, required this.createdAt});

  Report copyWith({ReportStatus? status}) {
    return Report(id: id, title: title, description: description, reporterId: reporterId, status: status ?? this.status, createdAt: createdAt);
  }
}

class RevenueEntry {
  final String id, description, userId;
  final double amount;
  final DateTime date;

  const RevenueEntry({required this.id, required this.description, required this.amount, required this.date, required this.userId});
}

enum ActivityType { newUser, newAgent, newAd, newReport, newSubscription, newMessage, userUpdate }

class ActivityItem {
  final String title, description;
  final DateTime time;
  final ActivityType type;

  const ActivityItem({required this.title, required this.description, required this.time, required this.type});

  String get timeAgo {
    final diff = DateTime.now().difference(time);
    if (diff.inMinutes < 1) return 'الآن';
    if (diff.inMinutes < 60) return 'منذ ${diff.inMinutes} دقيقة';
    if (diff.inHours < 24) return 'منذ ${diff.inHours} ساعة';
    return 'منذ ${diff.inDays} يوم';
  }
}

enum ContactType { complaint, inquiry, suggestion }
extension ContactTypeExt on ContactType {
  String get label {
    switch (this) {
      case ContactType.complaint: return 'شكوى';
      case ContactType.inquiry: return 'استفسار';
      case ContactType.suggestion: return 'اقتراح';
    }
  }
}

class ContactMessage {
  final String id, senderName, senderEmail, message;
  final ContactType type;
  final DateTime createdAt;
  final bool isRead;

  const ContactMessage({required this.id, required this.senderName, required this.senderEmail, required this.message, required this.type, required this.createdAt, required this.isRead});

  ContactMessage copyWith({bool? isRead}) {
    return ContactMessage(id: id, senderName: senderName, senderEmail: senderEmail, message: message, type: type, createdAt: createdAt, isRead: isRead ?? this.isRead);
  }
}
