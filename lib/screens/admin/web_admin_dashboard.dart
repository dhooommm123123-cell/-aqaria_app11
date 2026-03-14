import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';
import '../../services/admin_data_service.dart';
import 'web_users_page.dart';
import 'web_agents_page.dart';
import 'web_employees_page.dart';

class WebAdminDashboard extends StatefulWidget {
  const WebAdminDashboard({super.key});

  @override
  State<WebAdminDashboard> createState() => _WebAdminDashboardState();
}

class _WebAdminDashboardState extends State<WebAdminDashboard> {
  int _selectedIndex = 0;
  final _adminService = AdminDataService();

  final _menuItems = <_SideMenuItem>[
    _SideMenuItem(Iconsax.chart_square, 'لوحة القيادة'),
    _SideMenuItem(Iconsax.user_octagon, 'الموظفين'),
    _SideMenuItem(Iconsax.building_4, 'إدارة العقارات'),
    _SideMenuItem(Iconsax.people, 'إدارة العملاء'),
    _SideMenuItem(Iconsax.user_tick, 'إدارة الوكلاء'),
    _SideMenuItem(Iconsax.money_recive, 'المعاملات المالية'),
    _SideMenuItem(Iconsax.chart_2, 'التقارير'),
    _SideMenuItem(Iconsax.setting_2, 'الإعدادات'),
  ];

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 900;
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FC),
      appBar: isDesktop ? null : AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF1E293B)),
        title: Row(
          children: [
            Container(
              width: 32, height: 32,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF3B82F6), Color(0xFF2563EB)]),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Iconsax.building_4, size: 16, color: Colors.white),
            ),
            const SizedBox(width: 8),
            const Text('عقاراتي - الإدارة', style: TextStyle(color: Color(0xFF1E293B), fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
      drawer: isDesktop ? null : Drawer(child: _buildSidebar(isMobile: true)),
      body: Row(
        children: [
          if (isDesktop) _buildSidebar(isMobile: false),
          Expanded(child: _buildMainContent()),
        ],
      ),
    );
  }

  // ===== SIDEBAR =====
  Widget _buildSidebar({bool isMobile = false}) {
    return Container(
      width: 260,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: isMobile ? [] : [
          BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 20, offset: const Offset(2, 0)),
        ],
      ),
      child: Column(
        children: [
          const SizedBox(height: 24),
          // Logo
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFF3B82F6), Color(0xFF2563EB)]),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Iconsax.building_4, size: 20, color: Colors.white),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('عقاراتي', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                    Text('لوحة تحكم المسؤول', style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          // Menu Items
          ...List.generate(_menuItems.length, (i) {
            final item = _menuItems[i];
            final isActive = _selectedIndex == i;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => setState(() => _selectedIndex = i),
                  borderRadius: BorderRadius.circular(12),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: isActive ? AppColors.primary.withOpacity(0.08) : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      border: isActive ? Border.all(color: AppColors.primary.withOpacity(0.15)) : null,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          item.icon,
                          size: 20,
                          color: isActive ? AppColors.primary : const Color(0xFF94A3B8),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          item.label,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                            color: isActive ? AppColors.primary : const Color(0xFF64748B),
                          ),
                        ),
                        if (isActive) ...[
                          const Spacer(),
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
          const Spacer(),
          // Divider
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Divider(color: Colors.grey.shade200),
          ),
          // Settings
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: ListTile(
              leading: const Icon(Iconsax.setting_2, size: 20, color: Color(0xFF94A3B8)),
              title: const Text('الإعدادات', style: TextStyle(fontSize: 13, color: Color(0xFF64748B))),
              dense: true,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              onTap: () {},
            ),
          ),
          // Admin profile
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: AppColors.primary.withOpacity(0.1),
                    child: const Text('أع', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF3B82F6))),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('أحمد العمراني', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF1E293B))),
                        Text('مدير النظام', style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEF4444).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Iconsax.logout, size: 16, color: Color(0xFFEF4444)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===== MAIN CONTENT =====
  Widget _buildMainContent() {
    switch (_selectedIndex) {
      case 0:
        return _buildDashboardPage();
      case 1:
        return const WebEmployeesPage();
      case 3:
        return const WebUsersPage();
      case 4:
        return const WebAgentsPage();
      default:
        return _buildComingSoonPage(_menuItems[_selectedIndex].label);
    }
  }

  // ===== DASHBOARD PAGE =====
  Widget _buildDashboardPage() {
    final isDesktop = MediaQuery.of(context).size.width >= 900;
    return SingleChildScrollView(
      padding: EdgeInsets.all(isDesktop ? 24 : 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('لوحة القيادة', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                    Text('مرحباً بك أحمد، إليك نظرة عامة على البيانات', style: TextStyle(fontSize: 13, color: Colors.grey.shade500), overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
              if (isDesktop)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _headerBtn(Iconsax.notification, badge: '3'),
                    const SizedBox(width: 8),
                    _headerBtn(Iconsax.message, badge: '5'),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 24),
          // Stats
          if (isDesktop)
            Row(
              children: [
                _dashStatCard('إجمالي الإيرادات', '${_adminService.totalRevenue.toStringAsFixed(0)} ر.س', '+23%', const Color(0xFF8B5CF6), Iconsax.money_recive, isDesktop: true),
                const SizedBox(width: 16),
                _dashStatCard('مشتركين جدد', '${_adminService.totalUsers}', '+18%', const Color(0xFF3B82F6), Iconsax.user_add, isDesktop: true),
                const SizedBox(width: 16),
                _dashStatCard('عقارات معلقة', '${_adminService.pendingAgents}', '-5%', const Color(0xFFF59E0B), Iconsax.building_4, isDesktop: true),
                const SizedBox(width: 16),
                _dashStatCard('بلاغات نشطة', '${_adminService.activeReports}', '+2', const Color(0xFFEF4444), Iconsax.warning_2, isDesktop: true),
              ],
            )
          else
            Column(
              children: [
                Row(
                  children: [
                    Expanded(child: _dashStatCard('الإيرادات', '${_adminService.totalRevenue.toStringAsFixed(0)}', '+23%', const Color(0xFF8B5CF6), Iconsax.money_recive, isDesktop: false)),
                    const SizedBox(width: 12),
                    Expanded(child: _dashStatCard('المشتركين', '${_adminService.totalUsers}', '+18%', const Color(0xFF3B82F6), Iconsax.user_add, isDesktop: false)),
                  ],
                ),
                Row(
                  children: [
                    Expanded(child: _dashStatCard('عقارات معلقة', '${_adminService.pendingAgents}', '-5%', const Color(0xFFF59E0B), Iconsax.building_4, isDesktop: false)),
                    const SizedBox(width: 12),
                    Expanded(child: _dashStatCard('بلاغات', '${_adminService.activeReports}', '+2', const Color(0xFFEF4444), Iconsax.warning_2, isDesktop: false)),
                  ],
                ),
              ],
            ),
          const SizedBox(height: 24),
          // Charts Row
          if (isDesktop)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: _buildRevenueChartCard()),
                const SizedBox(width: 16),
                Expanded(flex: 2, child: _buildUsersDistribution()),
              ],
            )
          else
            Column(
              children: [
                _buildRevenueChartCard(),
                const SizedBox(height: 16),
                _buildUsersDistribution(),
              ],
            ),
          const SizedBox(height: 24),
          // Recent Activity
          _buildRecentActivityCard(),
        ],
      ),
    );
  }

  Widget _headerBtn(IconData icon, {String? badge}) {
    return Stack(
      children: [
        Container(
          width: 42, height: 42,
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE2E8F0))),
          child: Icon(icon, size: 20, color: const Color(0xFF64748B)),
        ),
        if (badge != null)
          Positioned(
            top: 0, right: 0,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(color: Color(0xFFEF4444), shape: BoxShape.circle),
              child: Text(badge, style: const TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.w700)),
            ),
          ),
      ],
    );
  }

  Widget _dashStatCard(String title, String value, String change, Color color, IconData icon, {bool isDesktop = true}) {
    final isPositive = change.startsWith('+');
    final content = Container(
      width: isDesktop ? null : double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 44, height: 44,
                decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                child: Icon(icon, size: 22, color: color),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: (isPositive ? const Color(0xFF10B981) : const Color(0xFFEF4444)).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(change, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: isPositive ? const Color(0xFF10B981) : const Color(0xFFEF4444))),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(value, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
          const SizedBox(height: 4),
          Text(title, style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
        ],
      ),
    );
    return isDesktop ? Expanded(child: content) : Padding(padding: const EdgeInsets.only(bottom: 16), child: content);
  }

  // Revenue Chart
  Widget _buildRevenueChartCard() {
    final months = ['يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو'];
    final values = [28000.0, 35000.0, 42000.0, 38000.0, 50000.0, 45200.0];
    final maxVal = values.reduce((a, b) => a > b ? a : b);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('الإيرادات الشهرية', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF1E293B))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(color: const Color(0xFF10B981).withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                child: const Text('إجمالي: 238,200 ر.س', style: TextStyle(color: Color(0xFF10B981), fontSize: 12, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 200,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(months.length, (i) {
                final ratio = values[i] / maxVal;
                final isLast = i == months.length - 1;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text('${(values[i] / 1000).toInt()}K', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.grey.shade500)),
                        const SizedBox(height: 6),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 500),
                          height: 150 * ratio,
                          decoration: BoxDecoration(
                            gradient: isLast
                                ? const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF3B82F6), Color(0xFF2563EB)])
                                : null,
                            color: isLast ? null : const Color(0xFF3B82F6).withOpacity(0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(months[i], style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  // Users Distribution
  Widget _buildUsersDistribution() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('توزيع المستخدمين', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF1E293B))),
          const SizedBox(height: 24),
          Center(
            child: SizedBox(
              width: 160, height: 160,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 160, height: 160,
                    child: CircularProgressIndicator(
                      value: 0.65,
                      strokeWidth: 20,
                      backgroundColor: const Color(0xFFF59E0B).withOpacity(0.3),
                      valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF3B82F6)),
                      strokeCap: StrokeCap.round,
                    ),
                  ),
                  const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('65%', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                      Text('مستخدمين', style: TextStyle(fontSize: 11, color: Color(0xFF94A3B8))),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          _distributionItem('عملاء', '65%', const Color(0xFF3B82F6)),
          const SizedBox(height: 8),
          _distributionItem('وكلاء', '35%', const Color(0xFFF59E0B)),
        ],
      ),
    );
  }

  Widget _distributionItem(String label, String percent, Color color) {
    return Row(
      children: [
        Container(width: 12, height: 12, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3))),
        const SizedBox(width: 8),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
        const Spacer(),
        Text(percent, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.grey.shade700)),
      ],
    );
  }

  // Recent Activity
  Widget _buildRecentActivityCard() {
    final svcActivities = _adminService.recentActivities;

    IconData _iconFor(ActivityType t) {
      switch (t) {
        case ActivityType.newUser: return Iconsax.user_add;
        case ActivityType.newAgent: return Iconsax.user_tick;
        case ActivityType.newAd: return Iconsax.building_4;
        case ActivityType.newReport: return Iconsax.warning_2;
        case ActivityType.newSubscription: return Iconsax.crown_1;
        case ActivityType.newMessage: return Iconsax.message;
        case ActivityType.userUpdate: return Iconsax.edit_2;
      }
    }
    Color _colorFor(ActivityType t) {
      switch (t) {
        case ActivityType.newUser: return const Color(0xFF3B82F6);
        case ActivityType.newAgent: return const Color(0xFF10B981);
        case ActivityType.newAd: return const Color(0xFF10B981);
        case ActivityType.newReport: return const Color(0xFFEF4444);
        case ActivityType.newSubscription: return const Color(0xFF8B5CF6);
        case ActivityType.newMessage: return const Color(0xFFF59E0B);
        case ActivityType.userUpdate: return const Color(0xFF64748B);
      }
    }

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('آخر النشاطات', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF1E293B))),
              TextButton(onPressed: () {}, child: const Text('عرض الكل', style: TextStyle(fontSize: 12))),
            ],
          ),
          const SizedBox(height: 12),
          ...svcActivities.take(6).map((a) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Container(
                      width: 42, height: 42,
                      decoration: BoxDecoration(color: _colorFor(a.type).withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                      child: Icon(_iconFor(a.type), size: 20, color: _colorFor(a.type)),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(a.title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF1E293B))),
                          Text(a.description, style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
                        ],
                      ),
                    ),
                    Text(a.timeAgo, style: TextStyle(fontSize: 11, color: Colors.grey.shade400)),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  // Coming Soon page
  Widget _buildComingSoonPage(String title) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80, height: 80,
            decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(24)),
            child: Icon(Iconsax.code_1, size: 36, color: AppColors.primary),
          ),
          const SizedBox(height: 20),
          Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Color(0xFF1E293B))),
          const SizedBox(height: 8),
          Text('هذا القسم قيد التطوير', style: TextStyle(fontSize: 14, color: Colors.grey.shade500)),
        ],
      ),
    );
  }
}

class _SideMenuItem {
  final IconData icon;
  final String label;
  const _SideMenuItem(this.icon, this.label);
}

class _ActivityItem {
  final String title, subtitle, time;
  final IconData icon;
  final Color color;
  const _ActivityItem(this.title, this.subtitle, this.time, this.icon, this.color);
}
