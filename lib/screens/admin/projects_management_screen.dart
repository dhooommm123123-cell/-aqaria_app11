import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';
import '../../models/project_model.dart';
import '../../services/user_projects_service.dart';

class ProjectsManagementScreen extends StatefulWidget {
  const ProjectsManagementScreen({super.key});

  @override
  State<ProjectsManagementScreen> createState() =>
      _ProjectsManagementScreenState();
}

class _ProjectsManagementScreenState extends State<ProjectsManagementScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _projectsService = UserProjectsService();
  final _rejectionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _projectsService.addListener(_onServiceChanged);
  }

  void _onServiceChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _projectsService.removeListener(_onServiceChanged);
    _tabController.dispose();
    _rejectionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final all = _projectsService.userProjects;
    final pending = _projectsService.pendingProjects;
    final approved = _projectsService.approvedProjects;
    final rejected = _projectsService.rejectedProjects;

    return Scaffold(
      body: Column(
        children: [
          // HEADER
          Container(
            color: theme.scaffoldBackgroundColor.withOpacity(0.75),
            padding: EdgeInsets.fromLTRB(
              16,
              MediaQuery.of(context).padding.top + 12,
              16,
              0,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.arrow_forward_ios,
                          size: 18,
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'إدارة المشاريع',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    if (pending.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.orange.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Iconsax.clock,
                              size: 14,
                              color: Colors.orange,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${pending.length} بانتظارك',
                              style: const TextStyle(
                                color: Colors.orange,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _miniStat(
                      theme,
                      'معلق',
                      pending.length.toString(),
                      Colors.orange,
                    ),
                    const SizedBox(width: 8),
                    _miniStat(
                      theme,
                      'معتمد',
                      approved.length.toString(),
                      const Color(0xFF10B981),
                    ),
                    const SizedBox(width: 8),
                    _miniStat(
                      theme,
                      'مرفوض',
                      rejected.length.toString(),
                      const Color(0xFFEF4444),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TabBar(
                  controller: _tabController,
                  labelColor: AppColors.primary,
                  unselectedLabelColor: theme.colorScheme.onSurface.withOpacity(
                    0.45,
                  ),
                  indicatorColor: AppColors.primary,
                  indicatorSize: TabBarIndicatorSize.label,
                  labelStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                  tabs: [
                    Tab(text: 'الكل (${all.length})'),
                    Tab(text: 'معلق (${pending.length})'),
                    Tab(text: 'معتمد (${approved.length})'),
                    Tab(text: 'مرفوض (${rejected.length})'),
                  ],
                ),
              ],
            ),
          ),

          // LIST
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildProjectList(theme, all),
                _buildProjectList(theme, pending),
                _buildProjectList(theme, approved),
                _buildProjectList(theme, rejected),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _miniStat(ThemeData theme, String label, String count, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.15)),
        ),
        child: Column(
          children: [
            Text(
              count,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectList(ThemeData theme, List<Project> projects) {
    if (projects.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Iconsax.briefcase,
              size: 56,
              color: theme.colorScheme.onSurface.withOpacity(0.15),
            ),
            const SizedBox(height: 12),
            Text(
              'لا توجد مشاريع',
              style: TextStyle(
                color: theme.colorScheme.onSurface.withOpacity(0.4),
                fontSize: 15,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      itemCount: projects.length,
      itemBuilder: (context, i) => _buildProjectCard(theme, projects[i]),
    );
  }

  Widget _buildProjectCard(ThemeData theme, Project project) {
    Color statusColor;
    String statusLabel;
    IconData statusIcon;

    switch (project.approvalStatus) {
      case ApprovalStatus.pending:
        statusColor = Colors.orange;
        statusLabel = 'قيد المراجعة';
        statusIcon = Iconsax.clock;
        break;
      case ApprovalStatus.approved:
        statusColor = const Color(0xFF10B981);
        statusLabel = 'معتمد';
        statusIcon = Iconsax.tick_circle;
        break;
      case ApprovalStatus.rejected:
        statusColor = const Color(0xFFEF4444);
        statusLabel = 'مرفوض';
        statusIcon = Iconsax.close_circle;
        break;
    }

    // Category icon
    IconData catIcon;
    switch (project.category) {
      case 'بناء':
        catIcon = Iconsax.building_4;
        break;
      case 'تشطيب':
        catIcon = Iconsax.brush_1;
        break;
      case 'ترميم':
        catIcon = Iconsax.recovery_convert;
        break;
      case 'زفلتة':
        catIcon = Iconsax.truck;
        break;
      case 'تصميم':
        catIcon = Iconsax.pen_tool;
        break;
      case 'صيانة':
        catIcon = Iconsax.setting_2;
        break;
      default:
        catIcon = Iconsax.briefcase;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
        border: Border(right: BorderSide(color: statusColor, width: 3)),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Status + Category + Type
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(statusIcon, size: 11, color: statusColor),
                          const SizedBox(width: 3),
                          Text(
                            statusLabel,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: statusColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(catIcon, size: 10, color: AppColors.primary),
                          const SizedBox(width: 3),
                          Text(
                            project.category,
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.secondary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Text(
                        project.propertyType,
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                          color: AppColors.secondary,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      _formatDate(project.createdAt),
                      style: TextStyle(
                        fontSize: 10,
                        color: theme.colorScheme.onSurface.withOpacity(0.35),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // Title
                Text(
                  project.title,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),

                // Description
                if (project.description.isNotEmpty)
                  Text(
                    project.description,
                    style: TextStyle(
                      fontSize: 12,
                      color: theme.colorScheme.onSurface.withOpacity(0.5),
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                const SizedBox(height: 8),

                // Location
                Row(
                  children: [
                    Icon(
                      Iconsax.location,
                      size: 13,
                      color: theme.colorScheme.onSurface.withOpacity(0.4),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      project.locationLabel,
                      style: TextStyle(
                        fontSize: 11,
                        color: theme.colorScheme.onSurface.withOpacity(0.45),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),

                // Specs row
                Row(
                  children: [
                    _specChip(
                      theme,
                      Iconsax.ruler,
                      '${project.area.toInt()} م²',
                    ),
                    const SizedBox(width: 6),
                    if (project.bedrooms > 0) ...[
                      _specChip(
                        theme,
                        Icons.bed_outlined,
                        '${project.bedrooms} غرف',
                      ),
                      const SizedBox(width: 6),
                    ],
                    if (project.floors > 0)
                      _specChip(
                        theme,
                        Iconsax.building_4,
                        '${project.floors} أدوار',
                      ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF8B5CF6).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        project.budgetLabel,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF8B5CF6),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),

                // Duration + Services
                Row(
                  children: [
                    Icon(
                      Iconsax.timer_1,
                      size: 13,
                      color: theme.colorScheme.onSurface.withOpacity(0.4),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      project.duration,
                      style: TextStyle(
                        fontSize: 11,
                        color: theme.colorScheme.onSurface.withOpacity(0.45),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Icon(
                      Iconsax.user,
                      size: 13,
                      color: theme.colorScheme.onSurface.withOpacity(0.4),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        '${project.ownerName} - ${project.ownerPhone}',
                        style: TextStyle(
                          fontSize: 11,
                          color: theme.colorScheme.onSurface.withOpacity(0.45),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                // Additional services
                if (project.additionalServices.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 4,
                    runSpacing: 4,
                    children: project.additionalServices
                        .map(
                          (s) => Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF10B981).withOpacity(0.08),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Text(
                              s,
                              style: const TextStyle(
                                fontSize: 9,
                                color: Color(0xFF10B981),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ],
            ),
          ),

          // Rejection reason
          if (project.approvalStatus == ApprovalStatus.rejected &&
              project.rejectionReason != null)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(12, 0, 12, 8),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFEF4444).withOpacity(0.05),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(
                    Iconsax.info_circle,
                    size: 14,
                    color: Color(0xFFEF4444),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'سبب الرفض: ${project.rejectionReason}',
                      style: const TextStyle(
                        fontSize: 10,
                        color: Color(0xFFEF4444),
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // Action buttons
          Container(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: Row(
              children: [
                // View details
                Expanded(
                  child: GestureDetector(
                    onTap: () => _showProjectDetails(theme, project),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 9),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.onSurface.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Iconsax.eye,
                            size: 15,
                            color: theme.colorScheme.onSurface.withOpacity(0.5),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            'تفاصيل',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: theme.colorScheme.onSurface.withOpacity(
                                0.6,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),

                if (project.approvalStatus != ApprovalStatus.approved)
                  Expanded(
                    child: GestureDetector(
                      onTap: () => _approveProject(project),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        decoration: BoxDecoration(
                          color: const Color(0xFF10B981),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Iconsax.tick_circle,
                              size: 15,
                              color: Colors.white,
                            ),
                            SizedBox(width: 5),
                            Text(
                              'موافقة',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                if (project.approvalStatus != ApprovalStatus.approved)
                  const SizedBox(width: 8),

                if (project.approvalStatus != ApprovalStatus.rejected)
                  Expanded(
                    child: GestureDetector(
                      onTap: () => _showRejectDialog(project),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEF4444).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: const Color(0xFFEF4444).withOpacity(0.3),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Iconsax.close_circle,
                              size: 15,
                              color: Color(0xFFEF4444),
                            ),
                            SizedBox(width: 5),
                            Text(
                              'رفض',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFFEF4444),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                if (project.approvalStatus == ApprovalStatus.approved) ...[
                  const SizedBox(width: 8),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => _showRejectDialog(project),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEF4444).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: const Color(0xFFEF4444).withOpacity(0.3),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Iconsax.slash,
                              size: 15,
                              color: Color(0xFFEF4444),
                            ),
                            SizedBox(width: 5),
                            Text(
                              'إلغاء',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFFEF4444),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _specChip(ThemeData theme, IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: theme.colorScheme.onSurface.withOpacity(0.05),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 11,
            color: theme.colorScheme.onSurface.withOpacity(0.4),
          ),
          const SizedBox(width: 3),
          Text(
            text,
            style: TextStyle(
              fontSize: 10,
              color: theme.colorScheme.onSurface.withOpacity(0.55),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  void _approveProject(Project project) {
    setState(() {
      _projectsService.approveProject(project.id);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('تم اعتماد مشروع "${project.title}" ✅'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: const Color(0xFF10B981),
      ),
    );
  }

  void _showRejectDialog(Project project) {
    _rejectionController.clear();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text(
          'رفض المشروع',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'مشروع: ${project.title}',
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
            ),
            const SizedBox(height: 12),
            const Text(
              'سبب الرفض:',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _rejectionController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'اكتب سبب الرفض ليظهر لصاحب المشروع...',
                hintStyle: const TextStyle(fontSize: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.all(12),
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                _quickReason('معلومات غير مكتملة'),
                _quickReason('ميزانية غير واقعية'),
                _quickReason('موقع غير صحيح'),
                _quickReason('مشروع مكرر'),
                _quickReason('مخالف للشروط'),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () {
              final reason = _rejectionController.text.isNotEmpty
                  ? _rejectionController.text
                  : 'مخالف لسياسة الاستخدام';
              setState(() {
                _projectsService.rejectProject(project.id, reason: reason);
              });
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('تم رفض مشروع "${project.title}" ❌'),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  backgroundColor: const Color(0xFFEF4444),
                ),
              );
            },
            child: const Text(
              'رفض',
              style: TextStyle(
                color: Color(0xFFEF4444),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _quickReason(String text) {
    return GestureDetector(
      onTap: () => _rejectionController.text = text,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFFEF4444).withOpacity(0.06),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFEF4444).withOpacity(0.15)),
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 10, color: Color(0xFFEF4444)),
        ),
      ),
    );
  }

  void _showProjectDetails(ThemeData theme, Project project) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.75,
        maxChildSize: 0.95,
        minChildSize: 0.5,
        expand: false,
        builder: (_, controller) => SingleChildScrollView(
          controller: controller,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.onSurface.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'تفاصيل المشروع',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 20),

              _detailSection(theme, 'معلومات المشروع', Iconsax.document_text, [
                _detailRow(theme, 'العنوان', project.title),
                _detailRow(theme, 'التصنيف', project.category),
                _detailRow(theme, 'نوع العقار', project.propertyType),
                _detailRow(theme, 'الوصف', project.description),
              ]),
              const SizedBox(height: 16),

              _detailSection(theme, 'المواصفات', Iconsax.ruler, [
                _detailRow(theme, 'المساحة', '${project.area.toInt()} م²'),
                _detailRow(theme, 'عدد الأدوار', '${project.floors}'),
                _detailRow(theme, 'غرف النوم', '${project.bedrooms}'),
                _detailRow(theme, 'دورات المياه', '${project.bathrooms}'),
                _detailRow(theme, 'الصالات', '${project.livingRooms}'),
              ]),
              const SizedBox(height: 16),

              _detailSection(theme, 'الموقع', Iconsax.location, [
                _detailRow(theme, 'المدينة', project.city),
                _detailRow(theme, 'الحي', project.neighborhood),
                _detailRow(
                  theme,
                  'الإحداثيات',
                  '${project.latitude.toStringAsFixed(4)}, ${project.longitude.toStringAsFixed(4)}',
                ),
              ]),
              const SizedBox(height: 16),

              _detailSection(theme, 'الميزانية والجدول', Iconsax.dollar_circle, [
                _detailRow(theme, 'الميزانية', project.budgetLabel),
                _detailRow(theme, 'المدة المتوقعة', project.duration),
                if (project.startDate != null)
                  _detailRow(
                    theme,
                    'تاريخ البدء',
                    '${project.startDate!.day}/${project.startDate!.month}/${project.startDate!.year}',
                  ),
              ]),
              const SizedBox(height: 16),

              if (project.additionalServices.isNotEmpty)
                _detailSection(
                  theme,
                  'خدمات إضافية',
                  Iconsax.setting_4,
                  project.additionalServices
                      .map((s) => _detailRow(theme, '✅', s))
                      .toList(),
                ),
              if (project.additionalServices.isNotEmpty)
                const SizedBox(height: 16),

              _detailSection(theme, 'معلومات التواصل', Iconsax.user, [
                _detailRow(theme, 'الاسم', project.ownerName),
                _detailRow(theme, 'الجوال', project.ownerPhone),
                _detailRow(theme, 'طريقة التواصل', project.contactMethod),
              ]),

              if (project.notes != null && project.notes!.isNotEmpty) ...[
                const SizedBox(height: 16),
                _detailSection(theme, 'ملاحظات', Iconsax.note_1, [
                  _detailRow(theme, '', project.notes!),
                ]),
              ],

              const SizedBox(height: 24),
              // Action buttons
              if (project.approvalStatus == ApprovalStatus.pending)
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(ctx);
                          _approveProject(project);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            color: const Color(0xFF10B981),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Center(
                            child: Text(
                              'موافقة ✅',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(ctx);
                          _showRejectDialog(project);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEF4444).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFEF4444)),
                          ),
                          child: const Center(
                            child: Text(
                              'رفض ❌',
                              style: TextStyle(
                                color: Color(0xFFEF4444),
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _detailSection(
    ThemeData theme,
    String title,
    IconData icon,
    List<Widget> children,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: theme.colorScheme.onSurface.withOpacity(0.06),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: AppColors.primary),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...children,
        ],
      ),
    );
  }

  Widget _detailRow(ThemeData theme, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label.isNotEmpty) ...[
            SizedBox(
              width: 90,
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: theme.colorScheme.onSurface.withOpacity(0.45),
                ),
              ),
            ),
          ],
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
