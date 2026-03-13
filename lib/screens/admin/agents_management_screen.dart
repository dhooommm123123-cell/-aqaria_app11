import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';

class AgentsManagementScreen extends StatefulWidget {
  const AgentsManagementScreen({super.key});

  @override
  State<AgentsManagementScreen> createState() => _AgentsManagementScreenState();
}

class _AgentsManagementScreenState extends State<AgentsManagementScreen> {
  final _searchController = TextEditingController();
  String _selectedFilter = 'الجميع';
  final List<String> _filters = ['الجميع', 'نشط', 'قيد المراجعة', 'مرفوض'];

  final _agents = <_Agent>[
    _Agent(
      'عبدالرحمن الشهري',
      'ar.shahri@example.com',
      'مؤسسة العقارات الذهبية',
      'نشط',
      '12 مايو 2023',
      42,
      'مطور عقاري',
      '0512345678',
    ),
    _Agent(
      'سعاد المالكي',
      'suad@example.com',
      'شركة بيوت المميزة',
      'نشط',
      '01 يونيو 2024',
      18,
      'وسيط عقاري',
      '0523456789',
    ),
    _Agent(
      'فارس الحريص',
      'faris@example.com',
      'مكتب الفارس العقاري',
      'قيد المراجعة',
      '20 مارس 2024',
      5,
      'وسيط عقاري',
      '0534567890',
    ),
    _Agent(
      'داوود السالم',
      'dawood@example.com',
      'مجموعة السالم للعقارات',
      'نشط',
      '11 سبتمبر 2023',
      158,
      'مطور عقاري',
      '0545678901',
    ),
    _Agent(
      'عون السعدي',
      'awn@example.com',
      'شركة المسكن المريح',
      'مرفوض',
      '30 ديسمبر 2023',
      78,
      'مدير مشاريع',
      '789-376-0511',
    ),
  ];

  List<_Agent> get _filteredAgents {
    if (_selectedFilter == 'الجميع') return _agents;
    if (_selectedFilter == 'نشط') return _agents.where((a) => a.status == 'نشط').toList();
    if (_selectedFilter == 'قيد المراجعة') return _agents.where((a) => a.status == 'قيد المراجعة').toList();
    if (_selectedFilter == 'مرفوض') return _agents.where((a) => a.status == 'مرفوض').toList();
    return _agents;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filtered = _filteredAgents;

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
                  _buildStatsRow(theme),
                  const SizedBox(height: 16),
                  _buildSearchAndFilters(theme),
                  const SizedBox(height: 8),
                  _buildTableHeader(theme),
                  ...filtered.map((a) => _buildAgentRow(theme, a)),
                  const SizedBox(height: 16),
                  _buildPagination(theme),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('إضافة وكيل جديد', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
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
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF10B981).withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('إدارة الوكلاء (المعلنين)', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF10B981))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ===== STATS =====
  Widget _buildStatsRow(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Row(
        children: [
          _statCard('إجمالي الوكلاء', '1,248', '91%+ تقييم العملاء', const Color(0xFF3B82F6), Iconsax.people),
          const SizedBox(width: 10),
          _statCard('نشط', '942', 'وكيل نشط حالياً', const Color(0xFF10B981), Iconsax.tick_circle),
          const SizedBox(width: 10),
          _statCard('قيد المراجعة', '54', 'في الإنتظار', const Color(0xFFF59E0B), Iconsax.clock),
          const SizedBox(width: 10),
          _statCard('قيد مراجعة', '252', 'تحتاج مراجعة', const Color(0xFFEF4444), Iconsax.close_circle),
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
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 18, color: color),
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
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8)],
        ),
        child: Column(
          children: [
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
                  hintText: 'بحث بالاسم أو رقم الهاتف...',
                  hintStyle: TextStyle(fontSize: 12, color: Colors.grey.shade400),
                  prefixIcon: Icon(Iconsax.search_normal_1, size: 18, color: Colors.grey.shade400),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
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
            const SizedBox(width: 44),
            _tableHeaderText('معلومات الشركة', flex: 3),
            _tableHeaderText('حالة نشاط', flex: 1),
            _tableHeaderText('المؤهلات', flex: 2),
            _tableHeaderText('تاريخ التسجيل', flex: 2),
            _tableHeaderText('الإجراءات', flex: 1),
          ],
        ),
      ),
    );
  }

  Widget _tableHeaderText(String text, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Text(text, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.grey.shade600)),
    );
  }

  // ===== AGENT ROW =====
  Widget _buildAgentRow(ThemeData theme, _Agent agent) {
    Color statusColor;
    switch (agent.status) {
      case 'نشط':
        statusColor = const Color(0xFF10B981);
        break;
      case 'قيد المراجعة':
        statusColor = const Color(0xFFF59E0B);
        break;
      case 'مرفوض':
        statusColor = const Color(0xFFEF4444);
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
            // Status indicator
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(
                agent.status == 'نشط' ? Iconsax.tick_circle : agent.status == 'مرفوض' ? Iconsax.close_circle : Iconsax.clock,
                size: 16,
                color: statusColor,
              ),
            ),
            const SizedBox(width: 8),
            // Company info
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(agent.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF1E293B))),
                  const SizedBox(height: 2),
                  Text(agent.company, style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
                  Text(agent.phone, style: TextStyle(fontSize: 10, color: Colors.grey.shade400)),
                ],
              ),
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
                    Container(width: 6, height: 6, decoration: BoxDecoration(color: statusColor, shape: BoxShape.circle)),
                    const SizedBox(width: 4),
                    Flexible(child: Text(agent.status, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: statusColor), overflow: TextOverflow.ellipsis)),
                  ],
                ),
              ),
            ),
            // Qualifications
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${agent.propertiesCount} عقار', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.grey.shade700)),
                  Text(agent.specialization, style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
                ],
              ),
            ),
            // Date
            Expanded(
              flex: 2,
              child: Text(agent.joinDate, style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
            ),
            // Actions
            Expanded(
              flex: 1,
              child: Row(
                children: [
                  _actionIcon(Iconsax.eye, const Color(0xFF3B82F6)),
                  const SizedBox(width: 6),
                  _actionIcon(Iconsax.message, const Color(0xFF10B981)),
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
        decoration: BoxDecoration(color: color.withOpacity(0.08), borderRadius: BorderRadius.circular(8)),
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
            Text('عرض 10 من أصل 1,248 وكيل', style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
            Row(
              children: [
                _paginationBtn('السابق', enabled: false),
                const SizedBox(width: 4),
                _pageNum('1', isActive: true),
                _pageNum('2'),
                _pageNum('3'),
                Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: Text('...', style: TextStyle(color: Colors.grey.shade500))),
                _pageNum('12'),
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

  Widget _pageNum(String num, {bool isActive = false}) {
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
        child: Text(num, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: isActive ? Colors.white : const Color(0xFF64748B))),
      ),
    );
  }
}

class _Agent {
  final String name, email, company, status, joinDate, specialization, phone;
  final int propertiesCount;
  const _Agent(this.name, this.email, this.company, this.status, this.joinDate, this.propertiesCount, this.specialization, this.phone);
}
