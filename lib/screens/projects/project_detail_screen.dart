import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';
import '../../services/local_data_service.dart';
import 'submit_bid_screen.dart';

class ProjectDetailScreen extends StatefulWidget {
  final String projectId;
  final Map<String, dynamic> project;

  const ProjectDetailScreen({
    super.key,
    required this.projectId,
    required this.project,
  });

  @override
  State<ProjectDetailScreen> createState() => _ProjectDetailScreenState();
}

class _ProjectDetailScreenState extends State<ProjectDetailScreen> {
  final _dataService = LocalDataService();

  @override
  void initState() {
    super.initState();
    _dataService.addListener(_onChanged);
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _dataService.removeListener(_onChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final p = widget.project;
    final bidCount = _dataService.getBidCountForProject(widget.projectId);
    final hasAccepted = _dataService.hasAcceptedBid(widget.projectId);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ===== الصورة العلوية =====
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.arrow_back_ios_new,
                  size: 18,
                  color: Colors.white,
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    p['image'] ?? '',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: theme.colorScheme.surface,
                      child: Icon(
                        Iconsax.building,
                        size: 60,
                        color: theme.colorScheme.onSurface.withValues(
                          alpha: 0.1,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.6),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 16,
                    right: 16,
                    left: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _getCategoryColor(p['category'] ?? ''),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            p['category'] ?? '',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          p['title'] ?? '',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 18,
                          ),
                          maxLines: 2,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ===== شريط المعلومات السريعة =====
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        _quickInfoItem(
                          theme,
                          Iconsax.money_2,
                          p['budget'] ?? '',
                          'الميزانية',
                          const Color(0xFF10B981),
                        ),
                        _divider(theme),
                        _quickInfoItem(
                          theme,
                          Iconsax.calendar,
                          p['duration'] ?? '',
                          'المدة',
                          const Color(0xFF3B82F6),
                        ),
                        _divider(theme),
                        _quickInfoItem(
                          theme,
                          Iconsax.document_text,
                          '$bidCount عرض',
                          'العروض',
                          const Color(0xFFF59E0B),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ===== معلومات المشروع =====
                  _sectionHeader(theme, 'تفاصيل المشروع', Iconsax.info_circle),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.03),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        _detailRow(
                          theme,
                          Iconsax.location,
                          'الموقع',
                          p['location'] ?? '',
                        ),
                        if (p['specs'] != null) ...[
                          _detailDivider(theme),
                          _detailRow(
                            theme,
                            Iconsax.building,
                            'المواصفات',
                            p['specs']!,
                          ),
                        ],
                        _detailDivider(theme),
                        _detailRow(
                          theme,
                          Iconsax.user,
                          'صاحب المشروع',
                          p['client'] ?? '',
                        ),
                        _detailDivider(theme),
                        _detailRow(
                          theme,
                          Iconsax.clock,
                          'تاريخ النشر',
                          p['time'] ?? '',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ===== عدد العروض المقدمة =====
                  _sectionHeader(theme, 'العروض المقدمة', Iconsax.receipt_2),
                  const SizedBox(height: 12),
                  if (bidCount > 0)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.03),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: const Color(
                                    0xFFF59E0B,
                                  ).withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(
                                  Iconsax.people,
                                  size: 22,
                                  color: Color(0xFFF59E0B),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '$bidCount عرض مقدم',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 15,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      hasAccepted
                                          ? 'تمت الترسية على هذا المشروع'
                                          : 'المنافسة مفتوحة لجميع المقاولين',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: theme.colorScheme.onSurface
                                            .withValues(alpha: 0.5),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (hasAccepted)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF10B981),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Iconsax.tick_circle,
                                        size: 14,
                                        color: Colors.white,
                                      ),
                                      SizedBox(width: 4),
                                      Text(
                                        'تمت الترسية',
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
                          ),
                          const SizedBox(height: 12),
                          // أقل وأعلى عرض
                          ..._buildBidSummary(theme),
                        ],
                      ),
                    )
                  else
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.06,
                          ),
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Iconsax.document,
                            size: 40,
                            color: theme.colorScheme.onSurface.withValues(
                              alpha: 0.15,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'لا توجد عروض بعد',
                            style: TextStyle(
                              color: theme.colorScheme.onSurface.withValues(
                                alpha: 0.4,
                              ),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'كن أول من يقدم عرض!',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.colorScheme.onSurface.withValues(
                                alpha: 0.3,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),

      // ===== زر تقديم عرض =====
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(
          16,
          12,
          16,
          MediaQuery.of(context).padding.bottom + 12,
        ),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            // عدد العروض
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFF59E0B).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(
                    Iconsax.people,
                    size: 18,
                    color: Color(0xFFF59E0B),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '$bidCount',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                      color: Color(0xFFF59E0B),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // زر تقديم العرض
            Expanded(
              child: GestureDetector(
                onTap: hasAccepted
                    ? null
                    : () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => SubmitBidScreen(
                              projectId: widget.projectId,
                              projectTitle: p['title'] ?? '',
                              projectBudget: p['budget'] ?? '',
                            ),
                          ),
                        );
                        if (result == true && mounted) setState(() {});
                      },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    gradient: hasAccepted ? null : AppColors.primaryGradient,
                    color: hasAccepted ? Colors.grey[300] : null,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: hasAccepted
                        ? null
                        : [
                            BoxShadow(
                              color: AppColors.primary.withValues(alpha: 0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        hasAccepted ? Iconsax.lock : Iconsax.send_1,
                        size: 20,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        hasAccepted ? 'تمت الترسية' : 'تقديم عرض سعر',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildBidSummary(ThemeData theme) {
    final bids = _dataService.getBidsForProject(widget.projectId);
    if (bids.isEmpty) return [];

    final prices = bids.map((b) => b.priceOffer).toList()..sort();
    final minPrice = prices.first;
    final maxPrice = prices.last;

    final minBid = bids.firstWhere((b) => b.priceOffer == minPrice);
    final maxBid = bids.firstWhere((b) => b.priceOffer == maxPrice);

    return [
      Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFF10B981).withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            const Icon(
              Iconsax.arrow_down_2,
              size: 16,
              color: Color(0xFF10B981),
            ),
            const SizedBox(width: 6),
            const Text(
              'أقل عرض: ',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
            Text(
              minBid.priceLabel,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF10B981),
                fontWeight: FontWeight.w700,
              ),
            ),
            const Spacer(),
            ClipOval(
              child: Image.network(
                'https://ui-avatars.com/api/?name=${Uri.encodeComponent(minBid.agentName)}&background=random&color=fff&size=64',
                width: 16,
                height: 16,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                   width: 16, height: 16,
                   color: theme.colorScheme.onSurface.withValues(alpha: 0.1),
                   child: Icon(Iconsax.building_3, size: 10, color: theme.colorScheme.onSurface.withValues(alpha: 0.5)),
                ),
              ),
            ),
            const SizedBox(width: 4),
            Text(
              minBid.agentName,
              style: TextStyle(
                fontSize: 11,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      ),
      if (bids.length > 1) ...[
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFFEF4444).withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              const Icon(
                Iconsax.arrow_up_1,
                size: 16,
                color: Color(0xFFEF4444),
              ),
              const SizedBox(width: 6),
              const Text(
                'أعلى عرض: ',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
              Text(
                maxBid.priceLabel,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFFEF4444),
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              ClipOval(
                child: Image.network(
                  'https://ui-avatars.com/api/?name=${Uri.encodeComponent(maxBid.agentName)}&background=random&color=fff&size=64',
                  width: 16,
                  height: 16,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                     width: 16, height: 16,
                     color: theme.colorScheme.onSurface.withValues(alpha: 0.1),
                     child: Icon(Iconsax.building_3, size: 10, color: theme.colorScheme.onSurface.withValues(alpha: 0.5)),
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Text(
                maxBid.agentName,
                style: TextStyle(
                  fontSize: 11,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                ),
              ),
            ],
          ),
        ),
      ],
    ];
  }

  Widget _quickInfoItem(
    ThemeData theme,
    IconData icon,
    String value,
    String label,
    Color color,
  ) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 12,
              color: color,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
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

  Widget _divider(ThemeData theme) {
    return Container(
      width: 1,
      height: 40,
      color: theme.colorScheme.onSurface.withValues(alpha: 0.08),
    );
  }

  Widget _sectionHeader(ThemeData theme, String title, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 16, color: Colors.white),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _detailRow(
    ThemeData theme,
    IconData icon,
    String label,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(
            icon,
            size: 18,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.35),
          ),
          const SizedBox(width: 10),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _detailDivider(ThemeData theme) {
    return Divider(
      color: theme.colorScheme.onSurface.withValues(alpha: 0.06),
      height: 1,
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
}
