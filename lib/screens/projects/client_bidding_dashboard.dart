import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';
import '../../models/project_model.dart';
import '../../services/local_data_service.dart';
import '../messages/messages_screen.dart';
import '../notifications/bidding_notifications_screen.dart';
import 'project_bids_screen.dart';
import 'add_project_screen.dart';

/// شاشة العميل: مشاريعي + العروض المستلمة (Client Decision Center)
class ClientBiddingDashboard extends StatefulWidget {
  const ClientBiddingDashboard({super.key});

  @override
  State<ClientBiddingDashboard> createState() => _ClientBiddingDashboardState();
}

class _ClientBiddingDashboardState extends State<ClientBiddingDashboard>
    with SingleTickerProviderStateMixin {
  final _dataService = LocalDataService();
  late TabController _tabController;

  // بيانات العميل الحالي (في الواقع تُجلب من Auth)
  final String _currentClientId = 'client_1';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _dataService.addListener(_refresh);
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _tabController.dispose();
    _dataService.removeListener(_refresh);
    super.dispose();
  }

  List<Project> get _clientProjects =>
      _dataService.getClientProjects(_currentClientId);

  List<Project> get _openProjects =>
      _clientProjects.where((p) => p.isOpen).toList();
  List<Project> get _inProgressProjects =>
      _clientProjects.where((p) => p.isInProgress).toList();
  List<Project> get _completedProjects => _clientProjects
      .where((p) => p.status == ProjectStatus.completed)
      .toList();

  int get _totalBidsCount {
    int count = 0;
    for (final p in _clientProjects) {
      count += _dataService.getBidCountForProject(p.id);
    }
    return count;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final unreadCount = _dataService.getUnreadCount(_currentClientId);

    return Scaffold(
      body: Column(
        children: [
          // ===== HEADER =====
          Container(
            color: theme.scaffoldBackgroundColor,
            padding: EdgeInsets.fromLTRB(
              16,
              MediaQuery.of(context).padding.top + 16,
              16,
              8,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'مشاريعي',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                _headerIcon(
                  theme,
                  Iconsax.message,
                  badge: '2',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const MessagesScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(width: 8),
                _headerIcon(
                  theme,
                  Iconsax.notification,
                  badge: unreadCount > 0 ? '$unreadCount' : null,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const BiddingNotificationsScreen(),
                      ),
                    ).then((_) => setState(() {}));
                  },
                ),
              ],
            ),
          ),

          // ===== STATS BAR =====
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primary.withValues(alpha: 0.06),
                    AppColors.primaryLight.withValues(alpha: 0.03),
                  ],
                ),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.1),
                ),
              ),
              child: Row(
                children: [
                  _statItem(
                    theme,
                    '${_clientProjects.length}',
                    'مشاريعي',
                    const Color(0xFF3B82F6),
                  ),
                  Container(
                    width: 1,
                    height: 32,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.06),
                  ),
                  _statItem(
                    theme,
                    '$_totalBidsCount',
                    'العروض',
                    const Color(0xFFF59E0B),
                  ),
                  Container(
                    width: 1,
                    height: 32,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.06),
                  ),
                  _statItem(
                    theme,
                    '${_inProgressProjects.length}',
                    'قيد التنفيذ',
                    const Color(0xFF10B981),
                  ),
                  Container(
                    width: 1,
                    height: 32,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.06),
                  ),
                  _statItem(
                    theme,
                    '${_openProjects.length}',
                    'مفتوحة',
                    const Color(0xFF8B5CF6),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // ===== TABS =====
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.06),
              ),
            ),
            child: TabBar(
              controller: _tabController,
              onTap: (_) => setState(() {}),
              labelColor: Colors.white,
              unselectedLabelColor: theme.colorScheme.onSurface.withValues(
                alpha: 0.5,
              ),
              labelStyle: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
              unselectedLabelStyle: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
              indicator: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(10),
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              dividerHeight: 0,
              padding: const EdgeInsets.all(4),
              tabs: [
                Tab(text: 'مفتوحة (${_openProjects.length})'),
                Tab(text: 'قيد التنفيذ (${_inProgressProjects.length})'),
                Tab(text: 'مكتملة (${_completedProjects.length})'),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // ===== PROJECT LIST =====
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildProjectList(
                  theme,
                  _openProjects,
                  'لا توجد مشاريع مفتوحة',
                  'أنشئ مشروعك الأول واحصل على عروض من المقاولين',
                ),
                _buildProjectList(
                  theme,
                  _inProgressProjects,
                  'لا توجد مشاريع قيد التنفيذ',
                  'عند قبول عرض على مشروعك سيظهر هنا',
                ),
                _buildProjectList(
                  theme,
                  _completedProjects,
                  'لا توجد مشاريع مكتملة',
                  '',
                ),
              ],
            ),
          ),
        ],
      ),

      // ===== زر إضافة مشروع =====
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddProjectScreen()),
          ).then((_) => setState(() {}));
        },
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Iconsax.add),
        label: const Text(
          'مشروع جديد',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
    );
  }

  Widget _buildProjectList(
    ThemeData theme,
    List<Project> projects,
    String emptyTitle,
    String emptySubtitle,
  ) {
    if (projects.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Iconsax.document,
              size: 64,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.12),
            ),
            const SizedBox(height: 14),
            Text(
              emptyTitle,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.35),
              ),
            ),
            if (emptySubtitle.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                emptySubtitle,
                style: TextStyle(
                  fontSize: 12,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.25),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: projects.length,
      itemBuilder: (context, index) =>
          _buildClientProjectCard(theme, projects[index]),
    );
  }

  Widget _buildClientProjectCard(ThemeData theme, Project project) {
    final bidCount = _dataService.getBidCountForProject(project.id);
    final hasAccepted = _dataService.hasAcceptedBid(project.id);
    final acceptedBid = _dataService.getAcceptedBid(project.id);
    final categoryColor = _getCategoryColor(project.category);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProjectBidsScreen(
              projectId: project.id,
              projectTitle: project.title,
            ),
          ),
        ).then((_) => setState(() {}));
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: hasAccepted
              ? Border.all(color: const Color(0xFF10B981), width: 1.5)
              : Border.all(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.06),
                ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // الصف الأول: التصنيف + العنوان + الحالة
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: categoryColor,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    project.category,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    project.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                _projectStatusBadge(project.status),
              ],
            ),
            const SizedBox(height: 10),

            // الصف الثاني: الموقع + الميزانية
            Row(
              children: [
                Icon(
                  Iconsax.location,
                  size: 14,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
                ),
                const SizedBox(width: 4),
                Text(
                  project.locationLabel,
                  style: TextStyle(
                    fontSize: 12,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                  ),
                ),
                const Spacer(),
                const Icon(Iconsax.money_2, size: 14, color: Color(0xFF10B981)),
                const SizedBox(width: 4),
                Text(
                  project.budgetLabel,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF10B981),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // الصف الثالث: عدد العروض + المقاول المقبول
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.03),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  // عدد العروض
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF59E0B).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Iconsax.people,
                          size: 14,
                          color: Color(0xFFF59E0B),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          '$bidCount عروض',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFFF59E0B),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),

                  // المقاول المقبول (إن وجد)
                  if (hasAccepted && acceptedBid != null) ...[
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF10B981).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Iconsax.tick_circle,
                              size: 14,
                              color: Color(0xFF10B981),
                            ),
                            const SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                acceptedBid.agentName,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFF10B981),
                                  fontWeight: FontWeight.w700,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ] else ...[
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Iconsax.eye, size: 14, color: Colors.white),
                          SizedBox(width: 5),
                          Text(
                            'عرض العروض',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _projectStatusBadge(ProjectStatus status) {
    Color color;
    String label;
    switch (status) {
      case ProjectStatus.open:
        color = const Color(0xFF10B981);
        label = 'مفتوح';
        break;
      case ProjectStatus.inProgress:
        color = const Color(0xFF3B82F6);
        label = 'قيد التنفيذ';
        break;
      case ProjectStatus.completed:
        color = const Color(0xFF8B5CF6);
        label = 'مكتمل';
        break;
      case ProjectStatus.cancelled:
        color = const Color(0xFFEF4444);
        label = 'ملغي';
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _statItem(ThemeData theme, String value, String label, Color color) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _headerIcon(
    ThemeData theme,
    IconData icon, {
    String? badge,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 8,
                ),
              ],
            ),
            child: Icon(
              icon,
              size: 20,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
          if (badge != null)
            Positioned(
              top: 0,
              left: 0,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: AppColors.error,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  badge,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'بناء':
        return const Color(0xFF3B82F6);
      case 'تشطيب':
        return const Color(0xFF10B981);
      case 'ترميم':
        return const Color(0xFFF59E0B);
      case 'زفلتة':
        return const Color(0xFF8B5CF6);
      case 'تصميم':
        return const Color(0xFFEC4899);
      case 'صيانة':
        return const Color(0xFF6366F1);
      default:
        return AppColors.primary;
    }
  }
}
