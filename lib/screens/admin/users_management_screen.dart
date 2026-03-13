import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';

class UsersManagementScreen extends StatefulWidget {
  const UsersManagementScreen({super.key});

  @override
  State<UsersManagementScreen> createState() => _UsersManagementScreenState();
}

class _UsersManagementScreenState extends State<UsersManagementScreen> {
  final _searchController = TextEditingController();
  String _selectedFilter = 'الجميع';
  final List<String> _filters = ['الجميع', 'نشط', 'منتظر', 'مقيد'];

  final _users = <_User>[
    _User(
      'خالد بن محمد',
      'khaled@example.com',
      'نشط',
      '12 يوليو 2024',
      12,
      'https://i.pravatar.cc/150?img=11',
    ),
    _User(
      'سارة المحطاني',
      'sara@example.com',
      'نشط',
      '03 مايو 2024',
      5,
      'https://i.pravatar.cc/150?img=5',
    ),
    _User(
      'عبدالعزيز العتيبي',
      'aziz@example.com',
      'موقوف',
      '24 أبريل 2024',
      0,
      'https://i.pravatar.cc/150?img=12',
    ),
    _User(
      'ليلى الشتري',
      'layla@example.com',
      'نشط',
      '15 أبريل 2024',
      21,
      'https://i.pravatar.cc/150?img=9',
    ),
    _User(
      'محمد العلي',
      'mohammed@example.com',
      'نشط',
      '10 مارس 2024',
      8,
      'https://i.pravatar.cc/150?img=3',
    ),
    _User(
      'نورة الشمري',
      'noura@example.com',
      'منتظر',
      '28 فبراير 2024',
      0,
      'https://i.pravatar.cc/150?img=25',
    ),
    _User(
      'فهد الدوسري',
      'fahad@example.com',
      'نشط',
      '15 يناير 2024',
      15,
      'https://i.pravatar.cc/150?img=7',
    ),
    _User(
      'ريم الحربي',
      'reem@example.com',
      'مقيد',
      '01 يناير 2024',
      3,
      'https://i.pravatar.cc/150?img=44',
    ),
  ];

  List<_User> get _filteredUsers {
    if (_selectedFilter == 'الجميع') return _users;
    if (_selectedFilter == 'نشط') return _users.where((u) => u.status == 'نشط').toList();
    if (_selectedFilter == 'منتظر') return _users.where((u) => u.status == 'منتظر').toList();
    if (_selectedFilter == 'مقيد') return _users.where((u) => u.status == 'مقيد' || u.status == 'موقوف').toList();
    return _users;
  }

  int get _activeCount => _users.where((u) => u.status == 'نشط').length;
  int get _newCount => 48;
  int get _pendingCount => _users.where((u) => u.status == 'منتظر' || u.status == 'موقوف').length;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filtered = _filteredUsers;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FC),
      body: Column(
        children: [
          _buildHeader(theme),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ===== STATS CARDS =====
                  _buildStatsRow(theme),
                  const SizedBox(height: 16),
                  // ===== SEARCH & FILTERS =====
                  _buildSearchAndFilters(theme),
                  const SizedBox(height: 8),
                  // ===== TABLE HEADER =====
                  _buildTableHeader(theme),
                  // ===== USER ROWS =====
                  ...filtered.map((u) => _buildUserRow(theme, u)),
                  const SizedBox(height: 16),
                  // ===== PAGINATION =====
                  _buildPagination(theme),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      // ===== FAB =====
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('إضافة عميل جديد', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  // ===== HEADER =====
  Widget _buildHeader(ThemeData theme) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 2)),
        ],
      ),
      padding: EdgeInsets.fromLTRB(16, MediaQuery.of(context).padding.top + 12, 16, 14),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.arrow_back_ios_new_rounded, size: 18, color: Color(0xFF64748B)),
            ),
          ),
          const SizedBox(width: 12),
          // App Logo
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF3B82F6), Color(0xFF2563EB)],
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Iconsax.building_4, size: 18, color: Colors.white),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('عقاراتي', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
              Text('لوحة تحكم المسؤول', style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
            ],
          ),
          const Spacer(),
          const Text('المستخدمين', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF1E293B))),
          const SizedBox(width: 8),
          Text('الرئيسية / العملاء', style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
        ],
      ),
    );
  }

  // ===== STATS ROW =====
  Widget _buildStatsRow(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Row(
        children: [
          _statCard('إجمالي العملاء', '1,284', '+12% عن الشهر السابق', const Color(0xFF3B82F6), Iconsax.people),
          const SizedBox(width: 10),
          _statCard('العملاء النشطين', '1,150', '92% من الإجمالي', const Color(0xFF10B981), Iconsax.tick_circle),
          const SizedBox(width: 10),
          _statCard('الجدد', '$_newCount', 'خلال أخر 30 يوماً', const Color(0xFFF59E0B), Iconsax.user_add),
          const SizedBox(width: 10),
          _statCard('مسائلات محلوظة', '14', 'تحتاج مراجعة', const Color(0xFFEF4444), Iconsax.warning_2),
        ],
      ),
    );
  }

  Widget _statCard(String title, String value, String subtitle, Color color, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 3)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, size: 18, color: color),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
            const SizedBox(height: 2),
            Text(title, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.grey.shade600)),
            const SizedBox(height: 4),
            Text(subtitle, style: TextStyle(fontSize: 9, color: Colors.grey.shade400)),
          ],
        ),
      ),
    );
  }

  // ===== SEARCH & FILTERS =====
  Widget _buildSearchAndFilters(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8),
          ],
        ),
        child: Column(
          children: [
            // Search
            Container(
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFFF8F9FC),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'بحث بإسم العميل , الإلكتروني أو الهاتف...',
                  hintStyle: TextStyle(fontSize: 12, color: Colors.grey.shade400),
                  prefixIcon: Icon(Iconsax.search_normal_1, size: 18, color: Colors.grey.shade400),
                  suffixIcon: Container(
                    margin: const EdgeInsets.all(4),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Iconsax.search_normal_1, size: 14, color: Colors.white),
                        SizedBox(width: 4),
                        Text('البحث', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Filter chips
            Row(
              children: [
                // Filter icon
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(Iconsax.filter, size: 16, color: Colors.grey.shade500),
                ),
                const SizedBox(width: 6),
                Text('تصفية', style: TextStyle(fontSize: 12, color: Colors.grey.shade600, fontWeight: FontWeight.w500)),
                const SizedBox(width: 10),
                ..._filters.map((f) => Padding(
                      padding: const EdgeInsets.only(left: 6),
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedFilter = f),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                          decoration: BoxDecoration(
                            color: _selectedFilter == f ? AppColors.primary : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: _selectedFilter == f ? AppColors.primary : const Color(0xFFE2E8F0),
                            ),
                          ),
                          child: Text(
                            f,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: _selectedFilter == f ? Colors.white : Colors.grey.shade600,
                            ),
                          ),
                        ),
                      ),
                    )),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ===== TABLE HEADER =====
  Widget _buildTableHeader(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFF1F5F9),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Row(
          children: [
            const SizedBox(width: 50),
            _tableHeaderText('العميل', flex: 3),
            _tableHeaderText('تاريخ التسجيل', flex: 2),
            _tableHeaderText('الحالة', flex: 1),
            _tableHeaderText('إجمالي العقارات', flex: 2),
            _tableHeaderText('الإجراءات', flex: 1),
          ],
        ),
      ),
    );
  }

  Widget _tableHeaderText(String text, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Text(
        text,
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.grey.shade600),
      ),
    );
  }

  // ===== USER ROW =====
  Widget _buildUserRow(ThemeData theme, _User user) {
    Color statusColor;
    switch (user.status) {
      case 'نشط':
        statusColor = const Color(0xFF10B981);
        break;
      case 'موقوف':
        statusColor = const Color(0xFFEF4444);
        break;
      case 'منتظر':
        statusColor = const Color(0xFFF59E0B);
        break;
      default:
        statusColor = const Color(0xFF9CA3AF);
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            left: BorderSide(color: const Color(0xFFE2E8F0).withOpacity(0.5)),
            right: BorderSide(color: const Color(0xFFE2E8F0).withOpacity(0.5)),
            bottom: const BorderSide(color: Color(0xFFE2E8F0)),
          ),
        ),
        child: Row(
          children: [
            // Avatar
            SizedBox(
              width: 50,
              child: CircleAvatar(
                radius: 20,
                backgroundColor: const Color(0xFFE2E8F0),
                backgroundImage: NetworkImage(user.avatar),
              ),
            ),
            // Name & Email
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(user.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF1E293B))),
                  const SizedBox(height: 2),
                  Text(user.email, style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
                ],
              ),
            ),
            // Date
            Expanded(
              flex: 2,
              child: Text(user.joinDate, style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
            ),
            // Status
            Expanded(
              flex: 1,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(color: statusColor, shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 4),
                    Text(user.status, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: statusColor)),
                  ],
                ),
              ),
            ),
            // Properties
            Expanded(
              flex: 2,
              child: Text('${user.propertiesCount} عقار', style: TextStyle(fontSize: 12, color: Colors.grey.shade700, fontWeight: FontWeight.w500)),
            ),
            // Actions
            Expanded(
              flex: 1,
              child: Row(
                children: [
                  _actionIcon(Iconsax.message, const Color(0xFF3B82F6)),
                  const SizedBox(width: 6),
                  _actionIcon(Iconsax.eye, const Color(0xFF10B981)),
                  const SizedBox(width: 6),
                  _actionIcon(Iconsax.trash, const Color(0xFFEF4444)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionIcon(IconData icon, Color color) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 14, color: color),
      ),
    );
  }

  // ===== PAGINATION =====
  Widget _buildPagination(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(bottom: Radius.circular(14)),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('عرض 1 إلى 8 من أصل 1,284 عميل', style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
            Row(
              children: [
                _paginationBtn('السابق', enabled: false),
                const SizedBox(width: 4),
                _paginationNumber('1', isActive: true),
                _paginationNumber('2'),
                _paginationNumber('3'),
                _paginationDots(),
                _paginationNumber('321'),
                const SizedBox(width: 4),
                _paginationBtn('التالي'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _paginationBtn(String text, {bool enabled = true}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: enabled ? Colors.white : const Color(0xFFF8F9FC),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Text(text, style: TextStyle(fontSize: 11, color: enabled ? const Color(0xFF64748B) : Colors.grey.shade400)),
    );
  }

  Widget _paginationNumber(String num, {bool isActive = false}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 2),
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: isActive ? null : Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Center(
        child: Text(
          num,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: isActive ? Colors.white : const Color(0xFF64748B),
          ),
        ),
      ),
    );
  }

  Widget _paginationDots() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text('...', style: TextStyle(color: Colors.grey.shade500)),
    );
  }
}

class _User {
  final String name, email, status, joinDate, avatar;
  final int propertiesCount;
  const _User(this.name, this.email, this.status, this.joinDate, this.propertiesCount, this.avatar);
}
