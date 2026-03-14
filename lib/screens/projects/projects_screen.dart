import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';
import '../../services/user_projects_service.dart';
import '../../services/local_data_service.dart';
import '../messages/messages_screen.dart';
import '../notifications/notifications_screen.dart';
import 'add_project_screen.dart';
import 'project_detail_screen.dart';

class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  String _selectedFilter = 'الجميع';
  final TextEditingController _searchController = TextEditingController();
  final _projectsService = UserProjectsService();
  final _dataService = LocalDataService();

  @override
  void initState() {
    super.initState();
    _projectsService.addListener(_onProjectsChanged);
    _dataService.addListener(_onProjectsChanged);
  }

  void _onProjectsChanged() {
    if (mounted) setState(() {});
  }

  // ===== بيانات المشاريع الثابتة =====
  final List<Map<String, dynamic>> _staticProjects = [
    {
      'id': 'static_0',
      'title': 'مطلوب إنشاء فيلا سكنية',
      'category': 'بناء',
      'location': 'حي الملقا، الرياض',
      'budget': '2,500,000 ريال',
      'duration': 'أكثر من سنة',
      'client': 'سعد العتيبي',
      'time': 'منذ ساعتين',
      'image':
          'https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=800',
      'specs': '4 غرف • 3 حمام • 350 م²',
    },
    {
      'id': 'static_1',
      'title': 'مطلوب بناء عمارة سكنية 4 أدوار',
      'category': 'بناء',
      'location': 'حي النخيل، الرياض',
      'budget': '850,000 ريال',
      'duration': '6-12 شهر',
      'client': 'أحمد محمد',
      'time': 'منذ 5 ساعات',
      'image':
          'https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=800',
      'specs': '16 شقة • 4 أدوار',
    },
    {
      'id': 'static_2',
      'title': 'مطلوب تشطيب شقة من الداخل',
      'category': 'تشطيب',
      'location': 'طريق الملك فهد، الرياض',
      'budget': '120,000 ريال',
      'duration': '1-3 أشهر',
      'client': 'خالد الشمري',
      'time': 'منذ يوم',
      'image':
          'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=800',
      'specs': '3 غرف • 2 حمام • 180 م²',
    },
    {
      'id': 'static_3',
      'title': 'مطلوب بناء مسجد حي',
      'category': 'بناء',
      'location': 'حي العليا، الرياض',
      'budget': '5,200,000 ريال',
      'duration': 'أكثر من سنة',
      'client': 'عبدالله القحطاني',
      'time': 'منذ يومين',
      'image':
          'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=800',
      'specs': '500 م² • طابقين',
    },
    {
      'id': 'static_4',
      'title': 'مطلوب ترميم منزل قديم',
      'category': 'ترميم',
      'location': 'حي الياسمين، الرياض',
      'budget': '180,000 ريال',
      'duration': '3-6 أشهر',
      'client': 'فهد الدوسري',
      'time': 'منذ 3 أيام',
      'image':
          'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800',
      'specs': '5 غرف • 3 حمام • 280 م²',
    },
    {
      'id': 'static_5',
      'title': 'مطلوب تشطيب فيلا دوبلكس',
      'category': 'تشطيب',
      'location': 'حي الورود، جدة',
      'budget': '350,000 ريال',
      'duration': '3-6 أشهر',
      'client': 'محمد الغامدي',
      'time': 'منذ 4 أيام',
      'image':
          'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800',
      'specs': '6 غرف • 4 حمام • 450 م²',
    },
    {
      'id': 'static_6',
      'title': 'مطلوب زفلتة أرض سكنية',
      'category': 'زفلتة',
      'location': 'حي المروج، الدمام',
      'budget': '95,000 ريال',
      'duration': '1-3 أشهر',
      'client': 'ناصر الحربي',
      'time': 'منذ 5 أيام',
      'image':
          'https://images.unsplash.com/photo-1504307651254-35680f356dfd?w=800',
      'specs': '600 م²',
    },
    {
      'id': 'static_7',
      'title': 'مطلوب بناء استراحة خاصة',
      'category': 'بناء',
      'location': 'طريق الدمام، الرياض',
      'budget': '480,000 ريال',
      'duration': '6-12 شهر',
      'client': 'تركي السبيعي',
      'time': 'منذ أسبوع',
      'image':
          'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?w=800',
      'specs': '3 غرف • 2 حمام • 200 م²',
    },
  ];

  // تحويل المشاريع المعتمدة من الخدمة
  List<Map<String, dynamic>> get _approvedUserProjects {
    return _projectsService.approvedProjects
        .map(
          (p) => <String, dynamic>{
            'id': 'user_${p.id}',
            'title': p.title,
            'category': p.category,
            'location': p.locationLabel,
            'budget': p.budgetLabel,
            'duration': p.duration,
            'client': p.ownerName,
            'time': 'جديد',
            'image': p.images.isNotEmpty
                ? p.images.first
                : 'https://images.unsplash.com/photo-1504307651254-35680f356dfd?w=800',
            'specs':
                '${p.area.toInt()} م² • ${p.bedrooms} غرف • ${p.bathrooms} حمام',
          },
        )
        .toList();
  }

  List<Map<String, dynamic>> get _allProjects => [
    ..._approvedUserProjects,
    ..._staticProjects,
  ];

  List<Map<String, dynamic>> get _filteredProjects {
    var all = _allProjects;

    if (_selectedFilter != 'الجميع') {
      all = all.where((p) => p['category'] == _selectedFilter).toList();
    }

    final query = _searchController.text.trim();
    if (query.isNotEmpty) {
      all = all
          .where(
            (p) =>
                (p['title'] as String).contains(query) ||
                (p['location'] as String).contains(query) ||
                (p['client'] as String).contains(query),
          )
          .toList();
    }

    return all;
  }

  @override
  void dispose() {
    _projectsService.removeListener(_onProjectsChanged);
    _dataService.removeListener(_onProjectsChanged);
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final projects = _filteredProjects;

    return Scaffold(
      body: Column(
        children: [
          // ===== HEADER =====
          Container(
            color: theme.scaffoldBackgroundColor.withValues(alpha: 0.75),
            child: Padding(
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
                      'المشاريع',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  _headerIcon(
                    theme,
                    Iconsax.message,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const MessagesScreen()),
                    ),
                  ),
                  const SizedBox(width: 8),
                  _headerIcon(
                    theme,
                    Iconsax.notification,
                    badge: '3',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const NotificationsScreen(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),

          // ===== SEARCH BAR =====
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.08),
                ),
              ),
              child: TextField(
                controller: _searchController,
                textAlign: TextAlign.right,
                textDirection: TextDirection.rtl,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'ابحث عن مشروع...',
                  hintStyle: TextStyle(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
                    fontSize: 13,
                  ),
                  prefixIcon: Icon(
                    Iconsax.search_normal,
                    size: 20,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 13,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),

          // ===== FILTER CHIPS + ADD BUTTON =====
          SizedBox(
            height: 42,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                GestureDetector(
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AddProjectScreen(),
                      ),
                    );
                    setState(() {});
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 22),
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'أضف مشروع',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                          SizedBox(width: 4),
                          Text(
                            '+',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                _filterChip('الجميع', Iconsax.category, theme),
                const SizedBox(width: 8),
                _filterChip('بناء', Iconsax.house, theme),
                const SizedBox(width: 8),
                _filterChip('تشطيب', Iconsax.brush_1, theme),
                const SizedBox(width: 8),
                _filterChip('ترميم', Iconsax.setting_2, theme),
                const SizedBox(width: 8),
                _filterChip('زفلتة', Iconsax.car, theme),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // ===== عدد المشاريع =====
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF10B981), Color(0xFF059669)],
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Iconsax.document_text,
                    size: 14,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'طلبات المشاريع',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF10B981).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '${projects.length}',
                    style: const TextStyle(
                      color: Color(0xFF10B981),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // ===== قائمة المشاريع =====
          Expanded(
            child: projects.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Iconsax.document,
                          size: 64,
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.15,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'لا توجد مشاريع',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: theme.colorScheme.onSurface.withValues(
                              alpha: 0.4,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'أضف مشروعك الأول',
                          style: TextStyle(
                            fontSize: 13,
                            color: theme.colorScheme.onSurface.withValues(
                              alpha: 0.3,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: projects.length,
                    itemBuilder: (context, index) =>
                        _buildProjectCard(theme, projects[index]),
                  ),
          ),
        ],
      ),
    );
  }

  // ===== بطاقة المشروع (مستطيلة مختصرة) =====
  Widget _buildProjectCard(ThemeData theme, Map<String, dynamic> project) {
    final categoryColor = _getCategoryColor(project['category'] ?? '');
    final isNew = project['time'] == 'جديد';
    final projectId = project['id'] ?? '';
    final bidCount = _dataService.getBidCountForProject(projectId);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                ProjectDetailScreen(projectId: projectId, project: project),
          ),
        ).then((_) => setState(() {}));
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.06),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== المحتوى =====
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // العنوان + التصنيف + الوقت
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: categoryColor,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          project['category'] ?? '',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          project['title'] ?? '',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (isNew)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF10B981),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: const Text(
                            'جديد',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 8,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 5),

                  // الموقع
                  Row(
                    children: [
                      Icon(
                        Iconsax.location,
                        size: 12,
                        color: theme.colorScheme.onSurface.withValues(
                          alpha: 0.4,
                        ),
                      ),
                      const SizedBox(width: 3),
                      Expanded(
                        child: Text(
                          project['location'] ?? '',
                          style: TextStyle(
                            fontSize: 11,
                            color: theme.colorScheme.onSurface.withValues(
                              alpha: 0.5,
                            ),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Icon(
                        Iconsax.clock,
                        size: 11,
                        color: theme.colorScheme.onSurface.withValues(
                          alpha: 0.3,
                        ),
                      ),
                      const SizedBox(width: 3),
                      Text(
                        project['time'] ?? '',
                        style: TextStyle(
                          fontSize: 10,
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),

                  // الميزانية + المدة
                  Row(
                    children: [
                      Icon(
                        Iconsax.money_2,
                        size: 12,
                        color: const Color(0xFF10B981),
                      ),
                      const SizedBox(width: 3),
                      Text(
                        project['budget'] ?? '',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF10B981),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      Icon(
                        Iconsax.calendar,
                        size: 12,
                        color: const Color(0xFF3B82F6),
                      ),
                      const SizedBox(width: 3),
                      Text(
                        project['duration'] ?? '',
                        style: const TextStyle(
                          fontSize: 10,
                          color: Color(0xFF3B82F6),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),

                  // العميل + عدد العروض + زر تقديم عرض
                  Row(
                    children: [
                      ClipOval(
                        child: Image.network(
                          project['clientImage'] ?? 'https://ui-avatars.com/api/?name=${Uri.encodeComponent(project['client'] ?? 'ع')}&background=random&color=fff&size=64',
                          width: 16,
                          height: 16,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            width: 16,
                            height: 16,
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.1),
                            child: Icon(
                              Iconsax.building_3,
                              size: 10,
                              color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        project['client'] ?? '',
                        style: TextStyle(
                          fontSize: 11,
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.5,
                          ),
                        ),
                      ),
                      if (bidCount > 0) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(
                              0xFFF59E0B,
                            ).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Iconsax.people,
                                size: 10,
                                color: Color(0xFFF59E0B),
                              ),
                              const SizedBox(width: 3),
                              Text(
                                '$bidCount عرض',
                                style: const TextStyle(
                                  fontSize: 9,
                                  color: Color(0xFFF59E0B),
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(7),
                        ),
                        child: const Text(
                          'تقديم عرض',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),

            // ===== الصورة المصغرة (يسار) =====
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                project['image'] ?? '',
                width: 90,
                height: 90,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Iconsax.building,
                    size: 30,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.2),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== FILTER CHIP =====
  Widget _filterChip(String label, IconData icon, ThemeData theme) {
    final isActive = _selectedFilter == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedFilter = label),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          gradient: isActive ? AppColors.primaryGradient : null,
          color: isActive ? null : theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: isActive
              ? null
              : Border.all(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.08),
                ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 15,
              color: isActive
                  ? Colors.white
                  : theme.colorScheme.onSurface.withValues(alpha: 0.5),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: isActive
                    ? Colors.white
                    : theme.colorScheme.onSurface.withValues(alpha: 0.7),
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== HEADER ICON =====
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

  // ===== لون التصنيف =====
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
      default:
        return AppColors.primary;
    }
  }

  // ===== أيقونة التصنيف =====
  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'بناء':
        return Iconsax.house;
      case 'تشطيب':
        return Iconsax.brush_1;
      case 'ترميم':
        return Iconsax.setting_2;
      case 'زفلتة':
        return Iconsax.car;
      default:
        return Iconsax.document;
    }
  }
}
