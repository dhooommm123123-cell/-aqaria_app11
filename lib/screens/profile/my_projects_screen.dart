import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';
import '../../models/project_model.dart';
import '../../services/user_projects_service.dart';
import '../../services/local_data_service.dart';
import '../projects/add_project_screen.dart';
import '../projects/project_bids_screen.dart';

class MyProjectsScreen extends StatefulWidget {
  const MyProjectsScreen({super.key});

  @override
  State<MyProjectsScreen> createState() => _MyProjectsScreenState();
}

class _MyProjectsScreenState extends State<MyProjectsScreen> {
  final _projectsService = UserProjectsService();
  final _dataService = LocalDataService();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final projects = _projectsService.userProjects;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'مقاولات',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(left: 12),
            child: GestureDetector(
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AddProjectScreen()),
                );
                setState(() {});
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.add, size: 18, color: Colors.white),
                    SizedBox(width: 4),
                    Text(
                      'إضافة',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      body: projects.isEmpty
          ? _buildEmptyState(theme)
          : _buildProjectsList(theme, projects),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withOpacity(0.06),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Iconsax.document_text,
                size: 48,
                color: theme.colorScheme.primary.withOpacity(0.3),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'لا توجد مشاريع بعد',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'أضف مشروعك الأول وابدأ في عرض\nطلباتك للمقاولين والشركات',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: theme.colorScheme.onSurface.withOpacity(0.45),
                height: 1.6,
              ),
            ),
            const SizedBox(height: 28),
            GestureDetector(
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AddProjectScreen()),
                );
                setState(() {});
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.add, color: Colors.white, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'أضف مشروعك الأول',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectsList(ThemeData theme, List<Project> projects) {
    final pending = projects
        .where((p) => p.approvalStatus == ApprovalStatus.pending)
        .length;
    final approved = projects
        .where((p) => p.approvalStatus == ApprovalStatus.approved)
        .length;
    final rejected = projects
        .where((p) => p.approvalStatus == ApprovalStatus.rejected)
        .length;

    return Column(
      children: [
        // شريط الإحصائيات
        Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withOpacity(0.04),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: theme.colorScheme.primary.withOpacity(0.1),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _statItem(
                theme,
                '${projects.length}',
                'إجمالي',
                Iconsax.document_text,
                theme.colorScheme.primary,
              ),
              Container(
                width: 1,
                height: 30,
                color: theme.colorScheme.onSurface.withOpacity(0.08),
              ),
              _statItem(
                theme,
                '$pending',
                'معلق',
                Iconsax.clock,
                Colors.orange,
              ),
              Container(
                width: 1,
                height: 30,
                color: theme.colorScheme.onSurface.withOpacity(0.08),
              ),
              _statItem(
                theme,
                '$approved',
                'معتمد',
                Iconsax.tick_circle,
                const Color(0xFF10B981),
              ),
              Container(
                width: 1,
                height: 30,
                color: theme.colorScheme.onSurface.withOpacity(0.08),
              ),
              _statItem(
                theme,
                '$rejected',
                'مرفوض',
                Iconsax.close_circle,
                const Color(0xFFEF4444),
              ),
            ],
          ),
        ),
        // القائمة
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: projects.length,
            itemBuilder: (context, index) =>
                _buildProjectCard(theme, projects[index], index),
          ),
        ),
      ],
    );
  }

  Widget _statItem(
    ThemeData theme,
    String value,
    String label,
    IconData icon,
    Color color,
  ) {
    return Column(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 16,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: theme.colorScheme.onSurface.withOpacity(0.4),
          ),
        ),
      ],
    );
  }

  Widget _statusBadge(Project project) {
    Color bgColor;
    String label;
    IconData icon;

    switch (project.approvalStatus) {
      case ApprovalStatus.pending:
        bgColor = Colors.orange;
        label = 'قيد المراجعة';
        icon = Iconsax.clock;
        break;
      case ApprovalStatus.approved:
        bgColor = const Color(0xFF10B981);
        label = 'معتمد';
        icon = Iconsax.tick_circle;
        break;
      case ApprovalStatus.rejected:
        bgColor = const Color(0xFFEF4444);
        label = 'مرفوض';
        icon = Iconsax.close_circle;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: Colors.white),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectCard(ThemeData theme, Project project, int index) {
    final bidCount = _dataService.getBidCountForProject('user_${project.id}');
    final hasAccepted = _dataService.hasAcceptedBid('user_${project.id}');

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
        border: project.approvalStatus == ApprovalStatus.rejected
            ? Border.all(
                color: const Color(0xFFEF4444).withOpacity(0.3),
                width: 1,
              )
            : isAcceptedBorder(hasAccepted),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // العنوان + الحالة
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: _getCategoryColor(project.category).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  project.category,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: _getCategoryColor(project.category),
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
              _statusBadge(project),
            ],
          ),

          // سبب الرفض
          if (project.approvalStatus == ApprovalStatus.rejected &&
              project.rejectionReason != null)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: 10),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFEF4444).withOpacity(0.06),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: const Color(0xFFEF4444).withOpacity(0.15),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Iconsax.info_circle,
                    size: 16,
                    color: Color(0xFFEF4444),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'سبب الرفض: ${project.rejectionReason}',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFFEF4444),
                        height: 1.3,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          const SizedBox(height: 10),

          // الموقع + التاريخ
          Row(
            children: [
              Icon(
                Iconsax.location,
                size: 13,
                color: theme.colorScheme.onSurface.withOpacity(0.4),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  project.locationLabel,
                  style: TextStyle(
                    fontSize: 12,
                    color: theme.colorScheme.onSurface.withOpacity(0.5),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(
                Iconsax.calendar,
                size: 13,
                color: theme.colorScheme.onSurface.withOpacity(0.3),
              ),
              const SizedBox(width: 4),
              Text(
                _formatDate(project.createdAt),
                style: TextStyle(
                  fontSize: 11,
                  color: theme.colorScheme.onSurface.withOpacity(0.35),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // الميزانية + المدة + حذف
          Row(
            children: [
              Icon(Iconsax.money_2, size: 13, color: const Color(0xFF10B981)),
              const SizedBox(width: 4),
              Text(
                project.budgetLabel,
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF10B981),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 14),
              Icon(Iconsax.clock, size: 13, color: const Color(0xFF3B82F6)),
              const SizedBox(width: 4),
              Text(
                project.duration,
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF3B82F6),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () => _confirmDelete(project, index),
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Iconsax.trash,
                    size: 16,
                    color: Color(0xFFEF4444),
                  ),
                ),
              ),
            ],
          ),

          // ===== شريط العروض المقدمة =====
          if (project.approvalStatus == ApprovalStatus.approved) ...[
            const SizedBox(height: 10),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProjectBidsScreen(
                      projectId: 'user_${project.id}',
                      projectTitle: project.title,
                    ),
                  ),
                ).then((_) => setState(() {}));
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: hasAccepted
                      ? const Color(0xFF10B981).withOpacity(0.06)
                      : const Color(0xFFF59E0B).withOpacity(0.06),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: hasAccepted
                        ? const Color(0xFF10B981).withOpacity(0.15)
                        : const Color(0xFFF59E0B).withOpacity(0.15),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      hasAccepted ? Iconsax.tick_circle5 : Iconsax.people,
                      size: 18,
                      color: hasAccepted
                          ? const Color(0xFF10B981)
                          : const Color(0xFFF59E0B),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        hasAccepted
                            ? 'تمت الترسية ✓'
                            : bidCount > 0
                            ? '$bidCount عرض مقدم - اضغط لعرض العروض'
                            : 'لا توجد عروض بعد',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: hasAccepted
                              ? const Color(0xFF10B981)
                              : const Color(0xFFF59E0B),
                        ),
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 14,
                      color: hasAccepted
                          ? const Color(0xFF10B981).withOpacity(0.5)
                          : const Color(0xFFF59E0B).withOpacity(0.5),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Border? isAcceptedBorder(bool hasAccepted) {
    if (hasAccepted) {
      return Border.all(
        color: const Color(0xFF10B981).withOpacity(0.3),
        width: 1,
      );
    }
    return null;
  }

  void _confirmDelete(Project project, int index) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text(
          'حذف المشروع',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        content: const Text(
          'هل أنت متأكد من حذف هذا المشروع؟ لا يمكن التراجع عن هذا الإجراء.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              'إلغاء',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              _projectsService.removeProject(project.id);
              setState(() {});
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم حذف المشروع بنجاح')),
              );
            },
            child: const Text(
              'حذف',
              style: TextStyle(
                color: AppColors.error,
                fontWeight: FontWeight.w700,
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
      default:
        return AppColors.primary;
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inMinutes < 1) return 'الآن';
    if (diff.inMinutes < 60) return 'منذ ${diff.inMinutes} دقيقة';
    if (diff.inHours < 24) return 'منذ ${diff.inHours} ساعة';
    if (diff.inDays < 7) return 'منذ ${diff.inDays} يوم';
    return '${date.day}/${date.month}/${date.year}';
  }
}
