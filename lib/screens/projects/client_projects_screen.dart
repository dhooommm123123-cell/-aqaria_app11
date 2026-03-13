import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/theme/app_colors.dart';
import '../../models/contractor_model.dart';
import '../messages/messages_screen.dart';
import '../notifications/notifications_screen.dart';
import 'add_project_screen.dart';
import 'contractor_detail_screen.dart';

/// شاشة العملاء: عرض إعلانات شركات المقاولات والخدمات
class ClientProjectsScreen extends StatefulWidget {
  const ClientProjectsScreen({super.key});

  @override
  State<ClientProjectsScreen> createState() => _ClientProjectsScreenState();
}

class _ClientProjectsScreenState extends State<ClientProjectsScreen> {
  String _selectedFilter = 'الجميع';
  final TextEditingController _searchController = TextEditingController();

  List<Contractor> get _filteredContractors {
    var list = sampleContractors.toList();

    if (_selectedFilter != 'الجميع') {
      list = list.where((c) => c.specialties.contains(_selectedFilter) || c.type == _selectedFilter).toList();
    }

    final query = _searchController.text.trim();
    if (query.isNotEmpty) {
      list = list.where((c) =>
        c.name.contains(query) ||
        c.city.contains(query) ||
        c.specialties.any((s) => s.contains(query)) ||
        c.type.contains(query)
      ).toList();
    }

    return list;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final contractors = _filteredContractors;

    return Scaffold(
      body: Column(
        children: [
          // ===== HEADER =====
          Container(
            color: theme.scaffoldBackgroundColor.withValues(alpha: 0.75),
            child: Padding(
              padding: EdgeInsets.fromLTRB(16, MediaQuery.of(context).padding.top + 16, 16, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text('مقدمو الخدمات', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
                  ),
                  _headerIcon(theme, Iconsax.message, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MessagesScreen()))),
                  const SizedBox(width: 8),
                  _headerIcon(theme, Iconsax.notification, badge: '3', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsScreen()))),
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
                border: Border.all(color: theme.colorScheme.onSurface.withValues(alpha: 0.08)),
              ),
              child: TextField(
                controller: _searchController,
                textAlign: TextAlign.right,
                textDirection: TextDirection.rtl,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'ابحث عن شركة أو مؤسسة...',
                  hintStyle: TextStyle(color: theme.colorScheme.onSurface.withValues(alpha: 0.4), fontSize: 13),
                  prefixIcon: Icon(Iconsax.search_normal, size: 20, color: theme.colorScheme.onSurface.withValues(alpha: 0.4)),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),

          // ===== FILTER CHIPS + ADD PROJECT =====
          SizedBox(
            height: 42,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AddProjectScreen()),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [Color(0xFF1565C0), Color(0xFF42A5F5)]),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Iconsax.add, size: 15, color: Colors.white),
                        const SizedBox(width: 6),
                        const Text('أضف مشروع', style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        )),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                _filterChip('الجميع', Iconsax.category, theme),
                const SizedBox(width: 8),
                _filterChip('شركة مقاولات', Iconsax.building_4, theme),
                const SizedBox(width: 8),
                _filterChip('مؤسسة', Iconsax.house, theme),
                const SizedBox(width: 8),
                _filterChip('مكتب هندسي', Iconsax.ruler, theme),
                const SizedBox(width: 8),
                _filterChip('بناء', Iconsax.house_2, theme),
                const SizedBox(width: 8),
                _filterChip('تشطيب', Iconsax.brush_1, theme),
                const SizedBox(width: 8),
                _filterChip('ترميم', Iconsax.setting_2, theme),
                const SizedBox(width: 8),
                _filterChip('صيانة', Iconsax.setting_4, theme),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // ===== عدد النتائج =====
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFFFF6F00), Color(0xFFF59E0B)]),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Iconsax.building_4, size: 14, color: Colors.white),
                ),
                const SizedBox(width: 8),
                Text('شركات ومؤسسات', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF6F00).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '${contractors.length}',
                    style: const TextStyle(color: Color(0xFFFF6F00), fontSize: 12, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // ===== قائمة الشركات =====
          Expanded(
            child: contractors.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Iconsax.building, size: 64, color: theme.colorScheme.onSurface.withValues(alpha: 0.15)),
                        const SizedBox(height: 14),
                        Text('لا توجد نتائج', style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.4))),
                        const SizedBox(height: 8),
                        Text('جرب تغيير معايير البحث', style: TextStyle(fontSize: 13, color: theme.colorScheme.onSurface.withValues(alpha: 0.3))),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: contractors.length,
                    itemBuilder: (context, index) => _buildContractorCard(theme, contractors[index]),
                  ),
          ),
        ],
      ),
    );
  }

  // ===== بطاقة الشركة/المؤسسة =====
  Widget _buildContractorCard(ThemeData theme, Contractor contractor) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => ContractorDetailScreen(contractor: contractor)));
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: theme.colorScheme.onSurface.withValues(alpha: 0.06)),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 12, offset: const Offset(0, 3))],
        ),
        child: Row(
          children: [
            // ===== المعلومات =====
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // الاسم + شارة مميز
                  Row(
                    children: [
                      if (contractor.isFeatured) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(colors: [Color(0xFFF59E0B), Color(0xFFF97316)]),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: const Text('مميز', style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700)),
                        ),
                        const SizedBox(width: 6),
                      ],
                      Expanded(
                        child: Text(
                          contractor.name,
                          style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700, fontSize: 14),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),

                  // النوع + الموقع
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(contractor.type, style: const TextStyle(color: AppColors.primary, fontSize: 9, fontWeight: FontWeight.w600)),
                      ),
                      const SizedBox(width: 8),
                      Icon(Iconsax.location, size: 12, color: theme.colorScheme.onSurface.withValues(alpha: 0.4)),
                      const SizedBox(width: 3),
                      Text(contractor.city, style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurface.withValues(alpha: 0.5))),
                    ],
                  ),
                  const SizedBox(height: 5),

                  // التخصصات
                  Wrap(
                    spacing: 4,
                    runSpacing: 4,
                    children: contractor.specialties.take(3).map((s) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981).withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(s, style: const TextStyle(fontSize: 9, color: Color(0xFF10B981), fontWeight: FontWeight.w600)),
                    )).toList(),
                  ),
                  const SizedBox(height: 6),

                  // التقييم + المشاريع + الخبرة
                  Row(
                    children: [
                      const Icon(Icons.star_rounded, size: 14, color: Color(0xFFFBBF24)),
                      const SizedBox(width: 2),
                      Text('${contractor.rating}', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 11)),
                      Text(' (${contractor.reviewsCount})', style: TextStyle(color: theme.colorScheme.onSurface.withValues(alpha: 0.35), fontSize: 9)),
                      const SizedBox(width: 10),
                      Icon(Iconsax.briefcase, size: 12, color: theme.colorScheme.onSurface.withValues(alpha: 0.35)),
                      const SizedBox(width: 3),
                      Text('${contractor.projectsCompleted} مشروع', style: TextStyle(fontSize: 10, color: theme.colorScheme.onSurface.withValues(alpha: 0.45))),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(colors: [Color(0xFF1565C0), Color(0xFF42A5F5)]),
                          borderRadius: BorderRadius.circular(7),
                        ),
                        child: const Text('تواصل', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 10)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),

            // ===== اللوغو =====
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: CachedNetworkImage(
                    imageUrl: contractor.logo,
                    width: 75,
                    height: 75,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                      width: 75, height: 75,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Iconsax.building, color: AppColors.primary, size: 28),
                    ),
                    errorWidget: (_, __, ___) => Container(
                      width: 75, height: 75,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Iconsax.building, color: AppColors.primary, size: 28),
                    ),
                  ),
                ),
                if (contractor.isVerified)
                  Positioned(
                    bottom: -2, right: -2,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(color: theme.colorScheme.surface, shape: BoxShape.circle),
                      child: const Icon(Icons.verified, size: 16, color: Color(0xFF3B82F6)),
                    ),
                  ),
              ],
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
          gradient: isActive
            ? const LinearGradient(colors: [Color(0xFF1565C0), Color(0xFF42A5F5)])
            : null,
          color: isActive ? null : theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: isActive ? null : Border.all(color: theme.colorScheme.onSurface.withValues(alpha: 0.08)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15, color: isActive ? Colors.white : theme.colorScheme.onSurface.withValues(alpha: 0.5)),
            const SizedBox(width: 6),
            Text(label, style: TextStyle(
              color: isActive ? Colors.white : theme.colorScheme.onSurface.withValues(alpha: 0.7),
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              fontSize: 12,
            )),
          ],
        ),
      ),
    );
  }

  // ===== HEADER ICON =====
  Widget _headerIcon(ThemeData theme, IconData icon, {String? badge, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            width: 42, height: 42,
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8)],
            ),
            child: Icon(icon, size: 20, color: theme.colorScheme.onSurface.withValues(alpha: 0.6)),
          ),
          if (badge != null)
            Positioned(
              top: 0, left: 0,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(color: AppColors.error, shape: BoxShape.circle),
                child: Text(badge, style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700)),
              ),
            ),
        ],
      ),
    );
  }
}
