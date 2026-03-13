import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/theme/app_colors.dart';
import '../../models/contractor_model.dart';
import 'contractor_detail_screen.dart';

class ContractorsListScreen extends StatefulWidget {
  const ContractorsListScreen({super.key});

  @override
  State<ContractorsListScreen> createState() => _ContractorsListScreenState();
}

class _ContractorsListScreenState extends State<ContractorsListScreen> {
  String _selectedType = 'الجميع';
  final _searchController = TextEditingController();

  final List<String> _types = ['الجميع', 'شركة مقاولات', 'مؤسسة', 'مكتب هندسي'];

  List<Contractor> get _filteredContractors {
    var list = sampleContractors.toList();

    // Filter by type
    if (_selectedType != 'الجميع') {
      list = list.where((c) => c.type == _selectedType).toList();
    }

    // Filter by search
    final query = _searchController.text.trim();
    if (query.isNotEmpty) {
      list = list.where((c) =>
        c.name.contains(query) ||
        c.city.contains(query) ||
        c.specialties.any((s) => s.contains(query))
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
            color: theme.scaffoldBackgroundColor,
            padding: EdgeInsets.fromLTRB(16, MediaQuery.of(context).padding.top + 12, 16, 0),
            child: Column(
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 40, height: 40,
                        decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(12)),
                        child: Icon(Icons.arrow_forward_ios, size: 18, color: theme.colorScheme.onSurface),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text('المقاولون والشركات', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                    const Spacer(),
                    Text('${contractors.length} شركة', style: TextStyle(color: theme.colorScheme.onSurface.withValues(alpha: 0.5), fontSize: 13)),
                  ],
                ),
                const SizedBox(height: 14),

                // ===== SEARCH =====
                Container(
                  height: 46,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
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
                const SizedBox(height: 12),
              ],
            ),
          ),

          // ===== TYPE FILTER =====
          SizedBox(
            height: 42,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: _types.map((type) {
                final isActive = _selectedType == type;
                return Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedType = type),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        gradient: isActive ? AppColors.primaryGradient : null,
                        color: isActive ? null : theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: isActive ? null : Border.all(color: theme.colorScheme.onSurface.withValues(alpha: 0.08)),
                      ),
                      child: Center(
                        child: Text(
                          type,
                          style: TextStyle(
                            color: isActive ? Colors.white : theme.colorScheme.onSurface.withValues(alpha: 0.65),
                            fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 14),

          // ===== CONTRACTORS LIST =====
          Expanded(
            child: contractors.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Iconsax.building, size: 56, color: theme.colorScheme.onSurface.withValues(alpha: 0.15)),
                        const SizedBox(height: 12),
                        Text('لا توجد نتائج', style: TextStyle(color: theme.colorScheme.onSurface.withValues(alpha: 0.4), fontSize: 15)),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
                    itemCount: contractors.length,
                    itemBuilder: (context, index) => _buildContractorCard(theme, contractors[index]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildContractorCard(ThemeData theme, Contractor contractor) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => ContractorDetailScreen(contractor: contractor)));
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Row(
          children: [
            // Logo
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: CachedNetworkImage(
                    imageUrl: contractor.logo,
                    width: 65, height: 65,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                      width: 65, height: 65,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(Iconsax.building, color: AppColors.primary),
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
            const SizedBox(width: 14),

            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(contractor.name, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700), maxLines: 1, overflow: TextOverflow.ellipsis),
                      ),
                      if (contractor.isFeatured)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(colors: [Color(0xFFF59E0B), Color(0xFFF97316)]),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text('مميز', style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700)),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(contractor.type, style: const TextStyle(color: AppColors.primary, fontSize: 10, fontWeight: FontWeight.w600)),
                      ),
                      const SizedBox(width: 8),
                      Icon(Iconsax.location, size: 12, color: theme.colorScheme.onSurface.withValues(alpha: 0.4)),
                      const SizedBox(width: 3),
                      Text(contractor.city, style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurface.withValues(alpha: 0.5))),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      // Rating
                      const Icon(Iconsax.star1, size: 14, color: Color(0xFFFBBF24)),
                      const SizedBox(width: 3),
                      Text('${contractor.rating}', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
                      Text(' (${contractor.reviewsCount})', style: TextStyle(color: theme.colorScheme.onSurface.withValues(alpha: 0.4), fontSize: 10)),
                      const SizedBox(width: 12),
                      // Projects
                      Icon(Iconsax.briefcase, size: 13, color: theme.colorScheme.onSurface.withValues(alpha: 0.4)),
                      const SizedBox(width: 3),
                      Text('${contractor.projectsCompleted} مشروع', style: TextStyle(color: theme.colorScheme.onSurface.withValues(alpha: 0.5), fontSize: 11)),
                      const Spacer(),
                      // Arrow
                      Icon(Icons.arrow_back_ios, size: 14, color: theme.colorScheme.onSurface.withValues(alpha: 0.3)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
