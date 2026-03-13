import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';
import '../../services/user_ads_service.dart';
import '../../services/user_projects_service.dart';
import 'users_management_screen.dart';
import 'reports_screen.dart';
import 'revenue_screen.dart';
import 'send_notification_screen.dart';
import 'ads_management_screen.dart';
import 'projects_management_screen.dart';
import 'agents_management_screen.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Column(
        children: [
          // ===== HEADER =====
          Container(
            color: theme.scaffoldBackgroundColor.withOpacity(0.75),
            padding: EdgeInsets.fromLTRB(16, MediaQuery.of(context).padding.top + 12, 16, 12),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.arrow_forward_ios, size: 18, color: theme.colorScheme.onSurface),
                  ),
                ),
                const SizedBox(width: 12),
                Text('\u0644\u0648\u062d\u0629 \u0627\u0644\u062a\u062d\u0643\u0645', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFF10B981).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(width: 7, height: 7, decoration: const BoxDecoration(color: Color(0xFF10B981), shape: BoxShape.circle)),
                      const SizedBox(width: 5),
                      const Text('\u0645\u062a\u0635\u0644', style: TextStyle(color: Color(0xFF10B981), fontSize: 11, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ===== CONTENT =====
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ===== STATS CARDS =====
                  _buildStatsGrid(theme),
                  const SizedBox(height: 20),

                  // ===== QUICK ACTIONS =====
                  _sectionTitle(theme, '\u0625\u062c\u0631\u0627\u0621\u0627\u062a \u0633\u0631\u064a\u0639\u0629'),
                  const SizedBox(height: 10),
                  _buildQuickActions(theme),
                  const SizedBox(height: 24),

                  // ===== REVENUE CHART =====
                  _sectionTitle(theme, '\u0627\u0644\u0625\u064a\u0631\u0627\u062f\u0627\u062a \u0627\u0644\u0634\u0647\u0631\u064a\u0629'),
                  const SizedBox(height: 10),
                  _buildRevenueChart(theme),
                  const SizedBox(height: 24),

                  // ===== RECENT ACTIVITY =====
                  _sectionTitle(theme, '\u0622\u062e\u0631 \u0627\u0644\u0646\u0634\u0627\u0637\u0627\u062a'),
                  const SizedBox(height: 10),
                  _buildRecentActivity(theme),
                  const SizedBox(height: 24),

                  // ===== RECENT REPORTS =====
                  _sectionTitle(theme, '\u0622\u062e\u0631 \u0627\u0644\u0628\u0644\u0627\u063a\u0627\u062a'),
                  const SizedBox(height: 10),
                  _buildRecentReports(theme),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(ThemeData theme, String title) {
    return Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700));
  }

  // ===== STATS GRID =====
  Widget _buildStatsGrid(ThemeData theme) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.5,
      children: [
        _statCard(theme, '\u0627\u0644\u0639\u0645\u0644\u0627\u0621', '1,248', '+12%', Iconsax.people, const Color(0xFF3B82F6)),
        _statCard(theme, '\u0627\u0644\u0639\u0642\u0627\u0631\u0627\u062a', '356', '+8%', Iconsax.building_4, const Color(0xFF10B981)),
        _statCard(theme, '\u0627\u0644\u0625\u064a\u0631\u0627\u062f\u0627\u062a', '45,200 \u0631.\u0633', '+23%', Iconsax.money, const Color(0xFF8B5CF6)),
        _statCard(theme, '\u0627\u0644\u0628\u0644\u0627\u063a\u0627\u062a', '18', '-5%', Iconsax.warning_2, const Color(0xFFEF4444)),
      ],
    );
  }

  Widget _statCard(ThemeData theme, String title, String value, String change, IconData icon, Color color) {
    final isPositive = change.startsWith('+');
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 38, height: 38,
                decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(11)),
                child: Icon(icon, size: 19, color: color),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: (isPositive ? const Color(0xFF10B981) : const Color(0xFFEF4444)).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  change,
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: isPositive ? const Color(0xFF10B981) : const Color(0xFFEF4444)),
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, fontSize: 20)),
              Text(title, style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurface.withOpacity(0.5))),
            ],
          ),
        ],
      ),
    );
  }

  // ===== QUICK ACTIONS =====
  Widget _buildQuickActions(ThemeData theme) {
    final pendingCount = UserAdsService().pendingCount;
    return Column(
      children: [
        Row(
          children: [
            _quickAction(theme, Iconsax.building_4, '\u0625\u062f\u0627\u0631\u0629\n\u0627\u0644\u0625\u0639\u0644\u0627\u0646\u0627\u062a', Colors.orange, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const AdsManagementScreen())).then((_) => setState(() {}));
            }, badge: pendingCount > 0 ? '$pendingCount' : null),
            const SizedBox(width: 10),
            _quickAction(theme, Iconsax.people, '\u0625\u062f\u0627\u0631\u0629\n\u0627\u0644\u0639\u0645\u0644\u0627\u0621', const Color(0xFF3B82F6), () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const UsersManagementScreen()));
            }),
            const SizedBox(width: 10),
            _quickAction(theme, Iconsax.money_recive, '\u0627\u0644\u0625\u064a\u0631\u0627\u062f\u0627\u062a\n\u0648\u0627\u0644\u0623\u0631\u0628\u0627\u062d', const Color(0xFF8B5CF6), () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const RevenueScreen()));
            }),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            _quickAction(theme, Iconsax.people, 'إدارة\nالوكلاء', const Color(0xFF0EA5E9), () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const AgentsManagementScreen()));
            }),
            const SizedBox(width: 10),
            _quickAction(theme, Iconsax.warning_2, '\u0627\u0644\u0628\u0644\u0627\u063a\u0627\u062a', const Color(0xFFEF4444), () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ReportsScreen()));
            }),
            const SizedBox(width: 10),
            _quickAction(theme, Iconsax.send_2, '\u0625\u0631\u0633\u0627\u0644\n\u062a\u0646\u0628\u064a\u0647', const Color(0xFF10B981), () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const SendNotificationScreen()));
            }),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            _quickAction(theme, Iconsax.briefcase, 'إدارة\nالمشاريع', const Color(0xFF8B5CF6), () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ProjectsManagementScreen())).then((_) => setState(() {}));
            }, badge: UserProjectsService().pendingCount > 0 ? '${UserProjectsService().pendingCount}' : null),
            const SizedBox(width: 10),
            Expanded(child: Container()),
            const SizedBox(width: 10),
            Expanded(child: Container()),
          ],
        ),
      ],
    );
  }

  Widget _quickAction(ThemeData theme, IconData icon, String label, Color color, VoidCallback onTap, {String? badge}) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: color.withOpacity(0.08),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: color.withOpacity(0.15)),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 42, height: 42,
                      decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
                      child: Icon(icon, size: 20, color: color),
                    ),
                    const SizedBox(height: 8),
                    Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: color, height: 1.3), textAlign: TextAlign.center),
                  ],
                ),
              ),
              if (badge != null)
                Positioned(
                  top: -4, left: 8,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(color: Color(0xFFEF4444), shape: BoxShape.circle),
                    child: Text(badge, style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700)),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // ===== REVENUE CHART (Simple bar chart) =====
  Widget _buildRevenueChart(ThemeData theme) {
    final months = ['\u064a\u0646\u0627', '\u0641\u0628\u0631', '\u0645\u0627\u0631', '\u0623\u0628\u0631', '\u0645\u0627\u064a', '\u064a\u0648\u0646'];
    final values = [28000.0, 35000.0, 42000.0, 38000.0, 50000.0, 45200.0];
    final maxVal = values.reduce((a, b) => a > b ? a : b);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('\u0625\u062c\u0645\u0627\u0644\u064a: 238,200 \u0631.\u0633', style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: const Color(0xFF10B981).withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                child: const Text('+23%', style: TextStyle(color: Color(0xFF10B981), fontSize: 11, fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 140,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(months.length, (i) {
                final ratio = values[i] / maxVal;
                final isLast = i == months.length - 1;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text('${(values[i] / 1000).toInt()}K', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w600, color: theme.colorScheme.onSurface.withOpacity(0.5))),
                        const SizedBox(height: 4),
                        Container(
                          height: 100 * ratio,
                          decoration: BoxDecoration(
                            gradient: isLast
                                ? const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF8B5CF6), Color(0xFF6366F1)])
                                : null,
                            color: isLast ? null : AppColors.primary.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(months[i], style: TextStyle(fontSize: 10, color: theme.colorScheme.onSurface.withOpacity(0.5))),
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

  // ===== RECENT ACTIVITY =====
  Widget _buildRecentActivity(ThemeData theme) {
    final activities = [
      _Activity('\u0639\u0645\u064a\u0644 \u062c\u062f\u064a\u062f', '\u0645\u062d\u0645\u062f \u0627\u0644\u0639\u0644\u064a \u0633\u062c\u0644 \u0641\u064a \u0627\u0644\u062a\u0637\u0628\u064a\u0642', '\u0645\u0646\u0630 5 \u062f\u0642\u0627\u0626\u0642', Iconsax.user_add, const Color(0xFF3B82F6)),
      _Activity('\u0625\u0639\u0644\u0627\u0646 \u062c\u062f\u064a\u062f', '\u062a\u0645 \u0646\u0634\u0631 \u0625\u0639\u0644\u0627\u0646 \u0641\u064a\u0644\u0627 \u0641\u064a \u062d\u064a \u0627\u0644\u0646\u062e\u064a\u0644', '\u0645\u0646\u0630 15 \u062f\u0642\u064a\u0642\u0629', Iconsax.building_4, const Color(0xFF10B981)),
      _Activity('\u0627\u0634\u062a\u0631\u0627\u0643 \u062c\u062f\u064a\u062f', '\u0633\u0627\u0631\u0629 \u0627\u0634\u062a\u0631\u0643\u062a \u0641\u064a \u0627\u0644\u0628\u0627\u0642\u0629 \u0627\u0644\u0645\u0645\u064a\u0632\u0629', '\u0645\u0646\u0630 \u0633\u0627\u0639\u0629', Iconsax.crown_1, const Color(0xFF8B5CF6)),
      _Activity('\u0628\u0644\u0627\u063a \u062c\u062f\u064a\u062f', '\u0628\u0644\u0627\u063a \u0639\u0644\u0649 \u0625\u0639\u0644\u0627\u0646 \u0645\u062e\u0627\u0644\u0641', '\u0645\u0646\u0630 3 \u0633\u0627\u0639\u0627\u062a', Iconsax.warning_2, const Color(0xFFEF4444)),
      _Activity('\u062f\u0641\u0639\u0629 \u062c\u062f\u064a\u062f\u0629', '\u062a\u0645 \u0627\u0633\u062a\u0644\u0627\u0645 500 \u0631.\u0633 \u0639\u0645\u0648\u0644\u0629', '\u0645\u0646\u0630 5 \u0633\u0627\u0639\u0627\u062a', Iconsax.money_recive, const Color(0xFFF59E0B)),
    ];

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        children: List.generate(activities.length, (i) {
          final a = activities[i];
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Row(
                  children: [
                    Container(
                      width: 40, height: 40,
                      decoration: BoxDecoration(color: a.color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                      child: Icon(a.icon, size: 18, color: a.color),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(a.title, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 2),
                          Text(a.subtitle, style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurface.withOpacity(0.5))),
                        ],
                      ),
                    ),
                    Text(a.time, style: TextStyle(fontSize: 10, color: theme.colorScheme.onSurface.withOpacity(0.4))),
                  ],
                ),
              ),
              if (i < activities.length - 1)
                Divider(height: 1, indent: 66, endIndent: 14, color: theme.colorScheme.onSurface.withOpacity(0.06)),
            ],
          );
        }),
      ),
    );
  }

  // ===== RECENT REPORTS =====
  Widget _buildRecentReports(ThemeData theme) {
    final reports = [
      _Report('\u0625\u0639\u0644\u0627\u0646 \u0645\u062e\u0627\u0644\u0641 - \u062d\u064a \u0627\u0644\u0639\u0644\u064a\u0627', '\u0645\u062d\u0645\u062f \u0639\u0628\u062f\u0627\u0644\u0644\u0647', '\u062c\u062f\u064a\u062f', const Color(0xFFEF4444)),
      _Report('\u0645\u0634\u0643\u0644\u0629 \u0641\u064a \u0627\u0644\u062f\u0641\u0639 \u0627\u0644\u0625\u0644\u0643\u062a\u0631\u0648\u0646\u064a', '\u0633\u0627\u0631\u0629 \u0627\u0644\u0642\u062d\u0637\u0627\u0646\u064a', '\u0642\u064a\u062f \u0627\u0644\u0645\u0639\u0627\u0644\u062c\u0629', const Color(0xFFF59E0B)),
      _Report('\u0627\u0642\u062a\u0631\u0627\u062d \u062a\u062d\u0633\u064a\u0646 \u0627\u0644\u0628\u062d\u062b', '\u0641\u0647\u062f \u0627\u0644\u062f\u0648\u0633\u0631\u064a', '\u062a\u0645 \u0627\u0644\u062d\u0644', const Color(0xFF10B981)),
    ];

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        children: List.generate(reports.length, (i) {
          final r = reports[i];
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Row(
                  children: [
                    Container(
                      width: 40, height: 40,
                      decoration: BoxDecoration(color: r.statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                      child: Icon(Iconsax.warning_2, size: 18, color: r.statusColor),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(r.title, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
                          const SizedBox(height: 2),
                          Text(r.reporter, style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurface.withOpacity(0.5))),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: r.statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                      child: Text(r.status, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: r.statusColor)),
                    ),
                  ],
                ),
              ),
              if (i < reports.length - 1)
                Divider(height: 1, indent: 66, endIndent: 14, color: theme.colorScheme.onSurface.withOpacity(0.06)),
            ],
          );
        }),
      ),
    );
  }
}

class _Activity {
  final String title, subtitle, time;
  final IconData icon;
  final Color color;
  const _Activity(this.title, this.subtitle, this.time, this.icon, this.color);
}

class _Report {
  final String title, reporter, status;
  final Color statusColor;
  const _Report(this.title, this.reporter, this.status, this.statusColor);
}
