import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';

class WebEmployeesPage extends StatefulWidget {
  const WebEmployeesPage({super.key});

  @override
  State<WebEmployeesPage> createState() => _WebEmployeesPageState();
}

class _WebEmployeesPageState extends State<WebEmployeesPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _searchController = TextEditingController();

  final _supervisors = <_Employee>[
    _Employee('أحمد العمراني', 'ahmed@aqarati.com', 'مشرف عام', 'متصل', 'منذ 5 دقائق', 'إدارة الإعلانات والعقارات', 28, 4.8),
    _Employee('سلطان المطيري', 'sultan@aqarati.com', 'مشرف القسم التقني', 'متصل', 'منذ 10 دقائق', 'الدعم الفني وإدارة النظام', 15, 4.6),
    _Employee('نورة الحربي', 'noura@aqarati.com', 'مشرفة خدمة العملاء', 'متصل', 'منذ ساعة', 'إدارة فريق خدمة العملاء', 42, 4.9),
    _Employee('عبدالله القحطاني', 'abdullah@aqarati.com', 'مشرف المبيعات', 'غير متصل', 'منذ 3 ساعات', 'إدارة فريق المبيعات', 35, 4.5),
  ];

  final _monitors = <_Employee>[
    _Employee('مريم الدوسري', 'mariam@aqarati.com', 'مراقب اتصالات', 'متصل', 'منذ 2 دقيقة', 'مراقبة اتصالات العملاء والرد على الاستفسارات', 156, 4.7),
    _Employee('فيصل الشهراني', 'faisal@aqarati.com', 'مراقب استفسارات', 'متصل', 'منذ 8 دقائق', 'الرد على استفسارات العملاء عبر الدردشة', 203, 4.8),
    _Employee('هند العتيبي', 'hind@aqarati.com', 'مراقب شكاوى', 'متصل', 'منذ 15 دقيقة', 'معالجة شكاوى العملاء والمتابعة', 89, 4.4),
    _Employee('خالد الزهراني', 'khalid@aqarati.com', 'مراقب اتصالات', 'غير متصل', 'منذ ساعتين', 'مراقبة اتصالات العملاء الواردة', 178, 4.6),
    _Employee('سارة المالكي', 'sara.m@aqarati.com', 'مراقب استفسارات', 'متصل', 'منذ دقيقة', 'الرد على الاستفسارات والدعم', 245, 4.9),
    _Employee('ياسر الغامدي', 'yaser@aqarati.com', 'مراقب شكاوى', 'غير متصل', 'منذ يوم', 'معالجة الشكاوى والبلاغات', 67, 4.3),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ===== Header =====
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('إدارة الموظفين', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                  Text('الرئيسية / الموظفين', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                ],
              ),
              ElevatedButton.icon(
                onPressed: () => _showAddEmployeeDialog(context),
                icon: const Icon(Icons.add, size: 18),
                label: const Text('إضافة موظف جديد', style: TextStyle(fontWeight: FontWeight.w600)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // ===== Stats =====
          Row(
            children: [
              _stat('إجمالي الموظفين', '${_supervisors.length + _monitors.length}', 'جميع الأقسام', const Color(0xFF3B82F6), Iconsax.people),
              const SizedBox(width: 14),
              _stat('المشرفين', '${_supervisors.length}', 'إدارة وإشراف', const Color(0xFF8B5CF6), Iconsax.shield_tick),
              const SizedBox(width: 14),
              _stat('المراقبين', '${_monitors.length}', 'اتصالات واستفسارات', const Color(0xFF10B981), Iconsax.headphone),
              const SizedBox(width: 14),
              _stat('متصل الآن', '${_getOnlineCount()}', 'نشط حالياً', const Color(0xFFF59E0B), Iconsax.activity),
            ],
          ),
          const SizedBox(height: 20),

          // ===== Main Content =====
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 4))],
            ),
            child: Column(
              children: [
                // Tabs + Search
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: Row(
                    children: [
                      // Tabs
                      Expanded(
                        child: TabBar(
                          controller: _tabController,
                          labelColor: AppColors.primary,
                          unselectedLabelColor: Colors.grey.shade500,
                          indicatorColor: AppColors.primary,
                          indicatorSize: TabBarIndicatorSize.label,
                          labelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                          unselectedLabelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                          tabs: [
                            Tab(text: 'الكل (${_supervisors.length + _monitors.length})'),
                            Tab(text: 'المشرفين (${_supervisors.length})'),
                            Tab(text: 'المراقبين (${_monitors.length})'),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Search
                      SizedBox(
                        width: 280,
                        height: 40,
                        child: TextField(
                          controller: _searchController,
                          decoration: InputDecoration(
                            hintText: 'بحث عن موظف...',
                            hintStyle: TextStyle(fontSize: 12, color: Colors.grey.shade400),
                            prefixIcon: Icon(Iconsax.search_normal_1, size: 18, color: Colors.grey.shade400),
                            filled: true,
                            fillColor: const Color(0xFFF8F9FC),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Colors.grey.shade200)),
                            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Colors.grey.shade200)),
                            contentPadding: const EdgeInsets.symmetric(vertical: 10),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(),
                // Content
                SizedBox(
                  height: 600,
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildEmployeeGrid([..._supervisors, ..._monitors]),
                      _buildEmployeeGrid(_supervisors),
                      _buildEmployeeGrid(_monitors),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  int _getOnlineCount() {
    return [..._supervisors, ..._monitors].where((e) => e.status == 'متصل').length;
  }

  // ===== Stats Card =====
  Widget _stat(String title, String value, String sub, Color color, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40, height: 40,
              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, size: 20, color: color),
            ),
            const SizedBox(height: 12),
            Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
            const SizedBox(height: 2),
            Text(title, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.grey.shade600)),
            const SizedBox(height: 4),
            Text(sub, style: TextStyle(fontSize: 10, color: Colors.grey.shade400)),
          ],
        ),
      ),
    );
  }

  // ===== Employee Grid =====
  Widget _buildEmployeeGrid(List<_Employee> employees) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: 1.2,
        ),
        itemCount: employees.length,
        itemBuilder: (context, i) => _employeeCard(employees[i]),
      ),
    );
  }

  // ===== Employee Card =====
  Widget _employeeCard(_Employee emp) {
    final isOnline = emp.status == 'متصل';
    final isSupervisor = _supervisors.contains(emp);
    final roleColor = isSupervisor ? const Color(0xFF8B5CF6) : const Color(0xFF10B981);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row: Avatar + Status
          Row(
            children: [
              // Avatar
              Stack(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: roleColor.withOpacity(0.12),
                    child: Text(
                      emp.name.split(' ').map((e) => e[0]).take(2).join(),
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: roleColor),
                    ),
                  ),
                  Positioned(
                    bottom: 0, right: 0,
                    child: Container(
                      width: 12, height: 12,
                      decoration: BoxDecoration(
                        color: isOnline ? const Color(0xFF10B981) : const Color(0xFF9CA3AF),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(emp.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF1E293B)), overflow: TextOverflow.ellipsis),
                    Text(emp.email, style: TextStyle(fontSize: 10, color: Colors.grey.shade500), overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
              // Menu
              PopupMenuButton<String>(
                icon: Icon(Icons.more_vert, size: 18, color: Colors.grey.shade400),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                itemBuilder: (_) => [
                  const PopupMenuItem(value: 'view', child: Row(children: [Icon(Iconsax.eye, size: 16), SizedBox(width: 8), Text('عرض الملف', style: TextStyle(fontSize: 12))])),
                  const PopupMenuItem(value: 'edit', child: Row(children: [Icon(Iconsax.edit_2, size: 16), SizedBox(width: 8), Text('تعديل', style: TextStyle(fontSize: 12))])),
                  const PopupMenuItem(value: 'delete', child: Row(children: [Icon(Iconsax.trash, size: 16, color: Color(0xFFEF4444)), SizedBox(width: 8), Text('حذف', style: TextStyle(fontSize: 12, color: Color(0xFFEF4444)))])),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          // Role Badge
          Row(
            children: [
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: roleColor.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                  child: Text(emp.role, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: roleColor), overflow: TextOverflow.ellipsis),
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: (isOnline ? const Color(0xFF10B981) : const Color(0xFF9CA3AF)).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(width: 5, height: 5, decoration: BoxDecoration(color: isOnline ? const Color(0xFF10B981) : const Color(0xFF9CA3AF), shape: BoxShape.circle)),
                    const SizedBox(width: 4),
                    Text(emp.status, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: isOnline ? const Color(0xFF10B981) : const Color(0xFF9CA3AF))),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Description
          Text(emp.description, style: TextStyle(fontSize: 10, color: Colors.grey.shade500), maxLines: 2, overflow: TextOverflow.ellipsis),
          const Spacer(),
          // Bottom Stats
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(10)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Iconsax.message_text, size: 14, color: Colors.grey.shade500),
                    const SizedBox(width: 4),
                    Text('${emp.tasksHandled} محادثة', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.grey.shade600)),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Iconsax.star1, size: 14, color: Color(0xFFF59E0B)),
                    const SizedBox(width: 4),
                    Text('${emp.rating}', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.grey.shade600)),
                  ],
                ),
                Text(emp.lastSeen, style: TextStyle(fontSize: 9, color: Colors.grey.shade400)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ===== Add Employee Dialog =====
  void _showAddEmployeeDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          width: 500,
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('إضافة موظف جديد', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF1E293B))),
                  IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close)),
                ],
              ),
              const SizedBox(height: 20),
              _dialogField('الاسم الكامل', 'أدخل اسم الموظف', Iconsax.user),
              const SizedBox(height: 14),
              _dialogField('البريد الإلكتروني', 'example@aqarati.com', Iconsax.sms),
              const SizedBox(height: 14),
              _dialogField('رقم الهاتف', '05xxxxxxxx', Iconsax.call),
              const SizedBox(height: 14),
              // Role dropdown
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('نوع الموظف', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.grey.shade700)),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        value: 'مشرف',
                        items: ['مشرف', 'مراقب اتصالات', 'مراقب استفسارات', 'مراقب شكاوى']
                            .map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(fontSize: 13))))
                            .toList(),
                        onChanged: (_) {},
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _dialogField('الوصف الوظيفي', 'وصف مختصر للمهام', Iconsax.document_text),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                      child: const Text('إلغاء', style: TextStyle(fontWeight: FontWeight.w600)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: const Text('تمت إضافة الموظف بنجاح ✓'),
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            backgroundColor: const Color(0xFF10B981),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('إضافة الموظف', style: TextStyle(fontWeight: FontWeight.w600)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dialogField(String label, String hint, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.grey.shade700)),
        const SizedBox(height: 6),
        TextField(
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(fontSize: 12, color: Colors.grey.shade400),
            prefixIcon: Icon(icon, size: 18, color: Colors.grey.shade400),
            filled: true,
            fillColor: const Color(0xFFF8F9FC),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Colors.grey.shade200)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Colors.grey.shade200)),
            contentPadding: const EdgeInsets.symmetric(vertical: 12),
          ),
        ),
      ],
    );
  }
}

class _Employee {
  final String name, email, role, status, lastSeen, description;
  final int tasksHandled;
  final double rating;
  const _Employee(this.name, this.email, this.role, this.status, this.lastSeen, this.description, this.tasksHandled, this.rating);
}
