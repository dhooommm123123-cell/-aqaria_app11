import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';

class WebAgentsPage extends StatefulWidget {
  const WebAgentsPage({super.key});

  @override
  State<WebAgentsPage> createState() => _WebAgentsPageState();
}

class _WebAgentsPageState extends State<WebAgentsPage> {
  String _selectedFilter = 'الجميع';
  final _searchController = TextEditingController();
  final _filters = ['الجميع', 'نشط', 'قيد المراجعة', 'مرفوض'];

  final _agents = <_WAgent>[
    _WAgent('عبدالرحمن الشهري', 'ar.shahri@example.com', 'مؤسسة العقارات الذهبية', 'نشط', '12 مايو 2023', 42, 'مطور عقاري'),
    _WAgent('سعاد المالكي', 'suad@example.com', 'شركة بيوت المميزة', 'نشط', '01 يونيو 2024', 18, 'وسيط عقاري'),
    _WAgent('فارس الحريص', 'faris@example.com', 'مكتب الفارس العقاري', 'قيد المراجعة', '20 مارس 2024', 5, 'وسيط عقاري'),
    _WAgent('داوود السالم', 'dawood@example.com', 'مجموعة السالم للعقارات', 'نشط', '11 سبتمبر 2023', 158, 'مطور عقاري'),
    _WAgent('عون السعدي', 'awn@example.com', 'شركة المسكن المريح', 'مرفوض', '30 ديسمبر 2023', 78, 'مدير مشاريع'),
  ];

  List<_WAgent> get _filtered {
    if (_selectedFilter == 'الجميع') return _agents;
    return _agents.where((a) => a.status == _selectedFilter).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final agents = _filtered;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('إدارة الوكلاء (المعلنين)', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                  Text('الرئيسية / الوكلاء', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                ],
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add, size: 18),
                label: const Text('إضافة وكيل جديد', style: TextStyle(fontWeight: FontWeight.w600)),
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
          Row(
            children: [
              _stat('إجمالي الوكلاء', '1,248', '91%+ تقييم العملاء', const Color(0xFF3B82F6), Iconsax.people),
              const SizedBox(width: 14),
              _stat('نشط', '942', 'وكيل نشط حالياً', const Color(0xFF10B981), Iconsax.tick_circle),
              const SizedBox(width: 14),
              _stat('قيد المراجعة', '54', 'في الإنتظار', const Color(0xFFF59E0B), Iconsax.clock),
              const SizedBox(width: 14),
              _stat('قيد مراجعة', '252', 'تحتاج مراجعة', const Color(0xFFEF4444), Iconsax.close_circle),
            ],
          ),
          const SizedBox(height: 20),
          // Table
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 4))],
            ),
            child: Column(
              children: [
                // Search & Filters
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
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
                              hintText: 'بحث بالاسم أو رقم الهاتف...',
                              hintStyle: TextStyle(fontSize: 12, color: Colors.grey.shade400),
                              prefixIcon: Icon(Iconsax.search_normal_1, size: 18, color: Colors.grey.shade400),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(border: Border.all(color: const Color(0xFFE2E8F0)), borderRadius: BorderRadius.circular(10)),
                        child: Icon(Iconsax.filter, size: 18, color: Colors.grey.shade500),
                      ),
                      const SizedBox(width: 8),
                      ..._filters.map((f) => Padding(
                            padding: const EdgeInsets.only(left: 6),
                            child: _filterChip(f),
                          )),
                    ],
                  ),
                ),
                // Header
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    border: Border(top: BorderSide(color: Colors.grey.shade200), bottom: BorderSide(color: Colors.grey.shade200)),
                  ),
                  child: Row(
                    children: [
                      _th('معلومات الشركة', flex: 4),
                      _th('حالة نشاط', flex: 2),
                      _th('المؤهلات', flex: 2),
                      _th('تاريخ التسجيل', flex: 2),
                      _th('الإجراءات', flex: 2),
                    ],
                  ),
                ),
                // Rows
                ...agents.map((a) => _agentRow(a)),
                // Pagination
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  decoration: BoxDecoration(border: Border(top: BorderSide(color: Colors.grey.shade200))),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('عرض 10 من أصل 1,248 وكيل', style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
                      Row(
                        children: [
                          _pgBtn('السابق', false),
                          const SizedBox(width: 4),
                          _pgNum('1', true), _pgNum('2', false), _pgNum('3', false),
                          Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: Text('...', style: TextStyle(color: Colors.grey.shade400))),
                          _pgNum('12', false),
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

  Widget _stat(String title, String value, String sub, Color color, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 4))]),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(width: 40, height: 40, decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: Icon(icon, size: 20, color: color)),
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

  Widget _filterChip(String label) {
    final active = _selectedFilter == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedFilter = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(color: active ? AppColors.primary : Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: active ? AppColors.primary : const Color(0xFFE2E8F0))),
        child: Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: active ? Colors.white : Colors.grey.shade600)),
      ),
    );
  }

  Widget _th(String t, {int flex = 1}) => Expanded(flex: flex, child: Text(t, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.grey.shade500)));

  Widget _agentRow(_WAgent a) {
    Color sc;
    switch (a.status) {
      case 'نشط': sc = const Color(0xFF10B981); break;
      case 'قيد المراجعة': sc = const Color(0xFFF59E0B); break;
      case 'مرفوض': sc = const Color(0xFFEF4444); break;
      default: sc = const Color(0xFF9CA3AF);
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Colors.grey.shade100))),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Row(
              children: [
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(color: sc.withOpacity(0.12), shape: BoxShape.circle),
                  child: Icon(a.status == 'نشط' ? Iconsax.tick_circle : a.status == 'مرفوض' ? Iconsax.close_circle : Iconsax.clock, size: 18, color: sc),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(a.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF1E293B))),
                      Text(a.company, style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
                      Text(a.email, style: TextStyle(fontSize: 10, color: Colors.grey.shade400)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: sc.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(width: 6, height: 6, decoration: BoxDecoration(color: sc, shape: BoxShape.circle)),
                  const SizedBox(width: 4),
                  Flexible(child: Text(a.status, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: sc), overflow: TextOverflow.ellipsis)),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${a.props} عقار', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.grey.shade700)),
                Text(a.specialization, style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
              ],
            ),
          ),
          Expanded(flex: 2, child: Text(a.date, style: TextStyle(fontSize: 12, color: Colors.grey.shade600))),
          Expanded(
            flex: 2,
            child: Row(
              children: [
                _actBtn(Iconsax.eye, const Color(0xFF3B82F6)),
                const SizedBox(width: 6),
                _actBtn(Iconsax.message, const Color(0xFF10B981)),
                const SizedBox(width: 6),
                _actBtn(Iconsax.trash, const Color(0xFFEF4444)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _actBtn(IconData icon, Color c) => InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(8),
        child: Container(width: 32, height: 32, decoration: BoxDecoration(color: c.withOpacity(0.08), borderRadius: BorderRadius.circular(8)), child: Icon(icon, size: 15, color: c)),
      );

  Widget _pgBtn(String t, bool en) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(color: en ? Colors.white : const Color(0xFFF8F9FC), borderRadius: BorderRadius.circular(8), border: Border.all(color: const Color(0xFFE2E8F0))),
        child: Text(t, style: TextStyle(fontSize: 11, color: en ? const Color(0xFF64748B) : Colors.grey.shade400)),
      );

  Widget _pgNum(String n, bool active) => Container(
        margin: const EdgeInsets.symmetric(horizontal: 2),
        width: 32, height: 32,
        decoration: BoxDecoration(color: active ? AppColors.primary : Colors.white, borderRadius: BorderRadius.circular(8), border: active ? null : Border.all(color: const Color(0xFFE2E8F0))),
        child: Center(child: Text(n, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: active ? Colors.white : const Color(0xFF64748B)))),
      );
}

class _WAgent {
  final String name, email, company, status, date, specialization;
  final int props;
  const _WAgent(this.name, this.email, this.company, this.status, this.date, this.props, this.specialization);
}
