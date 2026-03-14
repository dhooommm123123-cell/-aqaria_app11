import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';
import '../../services/admin_data_service.dart';

class WebUsersPage extends StatefulWidget {
  const WebUsersPage({super.key});

  @override
  State<WebUsersPage> createState() => _WebUsersPageState();
}

class _WebUsersPageState extends State<WebUsersPage> {
  String _selectedFilter = 'الجميع';
  final _searchController = TextEditingController();
  final _filters = ['الجميع', 'نشط', 'منتظر', 'مقيد'];
  final _adminService = AdminDataService();

  List<AppUser> get _filtered {
    final users = _adminService.users;
    if (_selectedFilter == 'الجميع') return users;
    if (_selectedFilter == 'نشط') return users.where((u) => u.status == UserStatus.active).toList();
    if (_selectedFilter == 'منتظر') return users.where((u) => u.status == UserStatus.pending).toList();
    if (_selectedFilter == 'مقيد') return users.where((u) => u.status == UserStatus.blocked).toList();
    return users;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final users = _filtered;
    final isMobile = MediaQuery.of(context).size.width < 900;
    return SingleChildScrollView(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          if (isMobile)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('المستخدمين', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                Text('الرئيسية / العملاء', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('إضافة عميل', style: TextStyle(fontWeight: FontWeight.w600)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ],
            )
          else
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('المستخدمين', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                    Text('الرئيسية / العملاء', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('إضافة عميل جديد', style: TextStyle(fontWeight: FontWeight.w600)),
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
          // Stats
          if (isMobile)
            Column(
              children: [
                Row(
                  children: [
                    _stat('العملاء', '${_adminService.totalUsers}', '+12%', const Color(0xFF3B82F6), Iconsax.people, isMobile: true),
                    const SizedBox(width: 14),
                    _stat('النشطين', '${_adminService.activeUsers}', 'من الإجمالي', const Color(0xFF10B981), Iconsax.tick_circle, isMobile: true),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _stat('الجدد', '${_adminService.newUsersThisMonth}', 'أخر 30 يوماً', const Color(0xFFF59E0B), Iconsax.user_add, isMobile: true),
                    const SizedBox(width: 14),
                    _stat('مسائلات', '${_adminService.blockedUsers + _adminService.pendingUsers}', 'تحتاج مراجعة', const Color(0xFFEF4444), Iconsax.warning_2, isMobile: true),
                  ],
                ),
              ],
            )
          else
            Row(
              children: [
                _stat('إجمالي العملاء', '${_adminService.totalUsers}', '+12% عن الشهر السابق', const Color(0xFF3B82F6), Iconsax.people),
                const SizedBox(width: 14),
                _stat('العملاء النشطين', '${_adminService.activeUsers}', '${_adminService.totalUsers > 0 ? ((_adminService.activeUsers / _adminService.totalUsers) * 100).toInt() : 0}% من الإجمالي', const Color(0xFF10B981), Iconsax.tick_circle),
                const SizedBox(width: 14),
                _stat('الجدد', '${_adminService.newUsersThisMonth}', 'خلال أخر 30 يوماً', const Color(0xFFF59E0B), Iconsax.user_add),
                const SizedBox(width: 14),
                _stat('مسائلات', '${_adminService.blockedUsers + _adminService.pendingUsers}', 'تحتاج مراجعة', const Color(0xFFEF4444), Iconsax.warning_2),
              ],
            ),
          const SizedBox(height: 20),
          // Table container
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 4))],
            ),
            child: Column(
              children: [
                // Search + Filters
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: isMobile
                      ? Column(
                          children: [
                            // Search
                            Container(
                              height: 42,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8F9FC),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: const Color(0xFFE2E8F0)),
                              ),
                              child: TextField(
                                controller: _searchController,
                                decoration: InputDecoration(
                                  hintText: 'بحث بإسم العميل أو الهاتف...',
                                  hintStyle: TextStyle(fontSize: 12, color: Colors.grey.shade400),
                                  prefixIcon: Icon(Iconsax.search_normal_1, size: 18, color: Colors.grey.shade400),
                                  border: InputBorder.none,
                                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            // Filters
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(border: Border.all(color: const Color(0xFFE2E8F0)), borderRadius: BorderRadius.circular(10)),
                                    child: Icon(Iconsax.filter, size: 18, color: Colors.grey.shade500),
                                  ),
                                  const SizedBox(width: 8),
                                  Text('تصفية', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                                  const SizedBox(width: 8),
                                  ..._filters.map((f) => Padding(
                                        padding: const EdgeInsets.only(left: 6),
                                        child: _filterChip(f),
                                      )),
                                ],
                              ),
                            ),
                          ],
                        )
                      : Row(
                          children: [
                            // Search
                            Expanded(
                              child: Container(
                                height: 42,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF8F9FC),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: const Color(0xFFE2E8F0)),
                                ),
                                child: TextField(
                                  controller: _searchController,
                                  decoration: InputDecoration(
                                    hintText: 'بحث بإسم العميل، الإلكتروني أو الهاتف...',
                                    hintStyle: TextStyle(fontSize: 12, color: Colors.grey.shade400),
                                    prefixIcon: Icon(Iconsax.search_normal_1, size: 18, color: Colors.grey.shade400),
                                    border: InputBorder.none,
                                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Filters
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(border: Border.all(color: const Color(0xFFE2E8F0)), borderRadius: BorderRadius.circular(10)),
                              child: Icon(Iconsax.filter, size: 18, color: Colors.grey.shade500),
                            ),
                            const SizedBox(width: 8),
                            Text('تصفية', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                            const SizedBox(width: 8),
                            ..._filters.map((f) => Padding(
                                  padding: const EdgeInsets.only(left: 6),
                                  child: _filterChip(f),
                                )),
                          ],
                        ),
                ),
                // Table Header and Rows
                _buildTableWrapper(
                  isMobile: isMobile,
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          border: Border(top: BorderSide(color: Colors.grey.shade200), bottom: BorderSide(color: Colors.grey.shade200)),
                        ),
                        child: Row(
                          children: [
                            const SizedBox(width: 56),
                            _thText('العميل', flex: 3),
                            _thText('تاريخ التسجيل', flex: 2),
                            _thText('الحالة', flex: 1),
                            _thText('إجمالي العقارات', flex: 2),
                            _thText('الإجراءات', flex: isMobile ? 3 : 2),
                          ],
                        ),
                      ),
                      // Rows
                      ...users.map((u) => _userRow(u, isMobile: isMobile)),
                    ],
                  ),
                ),
                // Pagination
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  decoration: BoxDecoration(border: Border(top: BorderSide(color: Colors.grey.shade200))),
                  child: isMobile 
                    ? Column(
                        children: [
                          Text('عرض 1 إلى ${users.length} من أصل 1,284 عميل', style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
                          const SizedBox(height: 12),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                _pgBtn('السابق', false),
                                const SizedBox(width: 4),
                                _pgNum('1', true),
                                _pgNum('2', false),
                                _pgNum('3', false),
                                Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: Text('...', style: TextStyle(color: Colors.grey.shade400))),
                                _pgNum('321', false),
                                const SizedBox(width: 4),
                                _pgBtn('التالي', true),
                              ],
                            ),
                          ),
                        ],
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('عرض 1 إلى ${users.length} من أصل 1,284 عميل', style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
                          Row(
                            children: [
                              _pgBtn('السابق', false),
                              const SizedBox(width: 4),
                              _pgNum('1', true),
                              _pgNum('2', false),
                              _pgNum('3', false),
                              Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: Text('...', style: TextStyle(color: Colors.grey.shade400))),
                              _pgNum('321', false),
                              const SizedBox(width: 4),
                              _pgBtn('التالي', true),
                            ],
                          ),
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

  Widget _stat(String title, String value, String sub, Color color, IconData icon, {bool isMobile = false}) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(isMobile ? 12 : 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: isMobile ? 32 : 40, height: isMobile ? 32 : 40,
              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, size: isMobile ? 16 : 20, color: color),
            ),
            SizedBox(height: isMobile ? 8 : 12),
            Text(value, style: TextStyle(fontSize: isMobile ? 18 : 24, fontWeight: FontWeight.w800, color: const Color(0xFF1E293B))),
            const SizedBox(height: 2),
            Text(title, style: TextStyle(fontSize: isMobile ? 10 : 12, fontWeight: FontWeight.w600, color: Colors.grey.shade600), maxLines: 1, overflow: TextOverflow.ellipsis),
            if (!isMobile) const SizedBox(height: 4),
            if (!isMobile) Text(sub, style: TextStyle(fontSize: 10, color: Colors.grey.shade400), maxLines: 1, overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }

  Widget _buildTableWrapper({required bool isMobile, required Widget child}) {
    if (!isMobile) return child;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SizedBox(
        width: 900,
        child: child,
      ),
    );
  }

  Widget _filterChip(String label) {
    final active = _selectedFilter == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedFilter = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: active ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: active ? AppColors.primary : const Color(0xFFE2E8F0)),
        ),
        child: Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: active ? Colors.white : Colors.grey.shade600)),
      ),
    );
  }

  Widget _thText(String t, {int flex = 1}) {
    return Expanded(flex: flex, child: Text(t, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.grey.shade500)));
  }

  Widget _userRow(AppUser u, {bool isMobile = false}) {
    Color sc;
    switch (u.status) {
      case UserStatus.active: sc = const Color(0xFF10B981); break;
      case UserStatus.blocked: sc = const Color(0xFFEF4444); break;
      case UserStatus.pending: sc = const Color(0xFFF59E0B); break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Colors.grey.shade100))),
      child: Row(
        children: [
          CircleAvatar(
                radius: 20,
                backgroundColor: const Color(0xFF3B82F6).withOpacity(0.1),
                child: Text(
                  u.name.split(' ').map((e) => e.isNotEmpty ? e[0] : '').take(2).join(),
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF3B82F6)),
                ),
              ),
          const SizedBox(width: 16),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(u.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF1E293B))),
                Text(u.email, style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
              ],
            ),
          ),
          Expanded(flex: 2, child: Text('${u.joinDate.year}/${u.joinDate.month}/${u.joinDate.day}', style: TextStyle(fontSize: 12, color: Colors.grey.shade600))),
          Expanded(
            flex: 1,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: sc.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(width: 6, height: 6, decoration: BoxDecoration(color: sc, shape: BoxShape.circle)),
                  const SizedBox(width: 4),
                  Flexible(child: Text(u.status.label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: sc), overflow: TextOverflow.ellipsis)),
                ],
              ),
            ),
          ),
          Expanded(flex: 2, child: Text('${u.propertiesCount} عقار', style: TextStyle(fontSize: 12, color: Colors.grey.shade700))),
          Expanded(
            flex: isMobile ? 3 : 2,
            child: Row(
              children: [
                _actBtn(Iconsax.message, const Color(0xFF3B82F6)),
                const SizedBox(width: 6),
                _actBtn(Iconsax.eye, const Color(0xFF10B981)),
                const SizedBox(width: 6),
                _actBtn(Iconsax.trash, const Color(0xFFEF4444)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _actBtn(IconData icon, Color c) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 32, height: 32,
        decoration: BoxDecoration(color: c.withOpacity(0.08), borderRadius: BorderRadius.circular(8)),
        child: Icon(icon, size: 15, color: c),
      ),
    );
  }

  Widget _pgBtn(String t, bool en) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(color: en ? Colors.white : const Color(0xFFF8F9FC), borderRadius: BorderRadius.circular(8), border: Border.all(color: const Color(0xFFE2E8F0))),
      child: Text(t, style: TextStyle(fontSize: 11, color: en ? const Color(0xFF64748B) : Colors.grey.shade400)),
    );
  }

  Widget _pgNum(String n, bool active) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 2),
      width: 32, height: 32,
      decoration: BoxDecoration(color: active ? AppColors.primary : Colors.white, borderRadius: BorderRadius.circular(8), border: active ? null : Border.all(color: const Color(0xFFE2E8F0))),
      child: Center(child: Text(n, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: active ? Colors.white : const Color(0xFF64748B)))),
    );
  }
}


