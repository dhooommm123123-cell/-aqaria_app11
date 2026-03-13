import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:share_plus/share_plus.dart';
import '../../core/theme/app_colors.dart';
import '../../core/localization/app_localizations.dart';
import '../../models/property_model.dart';
import '../../services/favorites_service.dart';
import '../messages/messages_screen.dart';
import '../notifications/notifications_screen.dart';

class _ProjectItem {
  final String title;
  final String type;
  final String location;
  final double price;
  final double area;
  final int rooms;
  final int bathrooms;
  final String imageUrl;
  final bool isFeatured;
  final int availableUnits;

  const _ProjectItem({
    required this.title,
    required this.type,
    required this.location,
    required this.price,
    required this.area,
    required this.rooms,
    required this.bathrooms,
    required this.imageUrl,
    this.isFeatured = false,
    required this.availableUnits,
  });
}

class RealEstateProjectsScreen extends StatefulWidget {
  const RealEstateProjectsScreen({super.key});

  @override
  State<RealEstateProjectsScreen> createState() =>
      _RealEstateProjectsScreenState();
}

class _RealEstateProjectsScreenState extends State<RealEstateProjectsScreen> {
  int _selectedFilter = 0;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  Property _toProperty(_ProjectItem p) {
    final typeMap = {
      'شقق': 'شقة',
      'فلل': 'فيلا',
      'عمائر': 'عمارة',
      'أراضي': 'أرض',
    };
    return Property(
      id: p.imageUrl,
      title: p.title,
      description: p.title,
      type: typeMap[p.type] ?? p.type,
      listingType: 'للبيع',
      price: p.price,
      priceLabel: _formatPrice(p.price),
      location: p.location,
      city: p.location.split(' - ').first,
      neighborhood: p.location.split(' - ').last,
      area: p.area,
      bedrooms: p.rooms,
      bathrooms: p.bathrooms,
      images: [p.imageUrl],
      agentId: '',
      agentName: '',
      agentPhone: '',
      createdAt: DateTime.now(),
      isFeatured: p.isFeatured,
    );
  }

  final List<_ProjectItem> _allProjects = const [
    _ProjectItem(
      title: 'شقة فاخرة في حي النرجس',
      type: 'شقق',
      location: 'الرياض - حي النرجس',
      price: 850000,
      area: 180,
      rooms: 4,
      bathrooms: 3,
      imageUrl:
          'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=600&h=400&fit=crop',
      isFeatured: true,
      availableUnits: 12,
    ),
    _ProjectItem(
      title: 'فيلا مودرن بمسبح خاص',
      type: 'فلل',
      location: 'جدة - حي الشاطئ',
      price: 3200000,
      area: 450,
      rooms: 6,
      bathrooms: 5,
      imageUrl:
          'https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=600&h=400&fit=crop',
      isFeatured: true,
      availableUnits: 1,
    ),
    _ProjectItem(
      title: 'عمارة سكنية استثمارية',
      type: 'عمائر',
      location: 'الرياض - حي العليا',
      price: 5500000,
      area: 900,
      rooms: 20,
      bathrooms: 20,
      imageUrl:
          'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=600&h=400&fit=crop',
      availableUnits: 8,
    ),
    _ProjectItem(
      title: 'أرض سكنية بموقع مميز',
      type: 'أراضي',
      location: 'الرياض - حي الملقا',
      price: 1200000,
      area: 625,
      rooms: 0,
      bathrooms: 0,
      imageUrl:
          'https://images.unsplash.com/photo-1500382017468-9049fed747ef?w=600&h=400&fit=crop',
      availableUnits: 3,
    ),
    _ProjectItem(
      title: 'شقة عصرية قريبة من الخدمات',
      type: 'شقق',
      location: 'الدمام - حي الفيصلية',
      price: 650000,
      area: 150,
      rooms: 3,
      bathrooms: 2,
      imageUrl:
          'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=600&h=400&fit=crop',
      availableUnits: 5,
    ),
    _ProjectItem(
      title: 'فيلا دوبلكس بحي راقي',
      type: 'فلل',
      location: 'الرياض - حي الياسمين',
      price: 2800000,
      area: 380,
      rooms: 5,
      bathrooms: 4,
      imageUrl:
          'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=600&h=400&fit=crop',
      isFeatured: true,
      availableUnits: 2,
    ),
    _ProjectItem(
      title: 'عمارة تجارية على شارع رئيسي',
      type: 'عمائر',
      location: 'جدة - حي الصفا',
      price: 8000000,
      area: 1200,
      rooms: 30,
      bathrooms: 30,
      imageUrl:
          'https://images.unsplash.com/photo-1554435493-93422e8220c8?w=600&h=400&fit=crop',
      availableUnits: 15,
    ),
    _ProjectItem(
      title: 'أرض تجارية على طريق الملك فهد',
      type: 'أراضي',
      location: 'الرياض - طريق الملك فهد',
      price: 4500000,
      area: 1000,
      rooms: 0,
      bathrooms: 0,
      imageUrl:
          'https://images.unsplash.com/photo-1628624747186-a941c476b7ef?w=600&h=400&fit=crop',
      availableUnits: 4,
    ),
    _ProjectItem(
      title: 'شقة بإطلالة بحرية',
      type: 'شقق',
      location: 'جدة - الكورنيش',
      price: 1100000,
      area: 200,
      rooms: 3,
      bathrooms: 2,
      imageUrl:
          'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=600&h=400&fit=crop',
      availableUnits: 7,
    ),
    _ProjectItem(
      title: 'فيلا مع حديقة واسعة',
      type: 'فلل',
      location: 'الخبر - حي الراكة',
      price: 2500000,
      area: 500,
      rooms: 7,
      bathrooms: 5,
      imageUrl:
          'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=600&h=400&fit=crop',
      availableUnits: 1,
    ),
  ];

  static const _filters = ['الكل', 'شقق', 'فلل', 'عمائر', 'أراضي'];
  static const _filterIcons = [
    Iconsax.category,
    Iconsax.building,
    Iconsax.house,
    Iconsax.buildings,
    Iconsax.map,
  ];

  List<_ProjectItem> get _filteredProjects {
    var projects = _allProjects;
    if (_selectedFilter > 0) {
      projects = projects
          .where((p) => p.type == _filters[_selectedFilter])
          .toList();
    }
    if (_searchQuery.isNotEmpty) {
      projects = projects.where((p) {
        return p.title.contains(_searchQuery) ||
            p.location.contains(_searchQuery) ||
            p.type.contains(_searchQuery);
      }).toList();
    }
    return projects;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context);
    final filtered = _filteredProjects;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // ===== HEADER =====
            Container(
              color: theme.scaffoldBackgroundColor,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                loc.projectsPageTitle,
                                style: theme.textTheme.headlineMedium,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                loc.projectsPageSubtitle,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.onSurface
                                      .withOpacity(0.6),
                                ),
                              ),
                            ],
                          ),
                        ),
                        _headerIcon(
                          context,
                          theme,
                          Iconsax.message,
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const MessagesScreen(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        _headerIcon(
                          context,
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
                    const SizedBox(height: 16),
                    // Search Bar
                    Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: _searchController,
                        onChanged: (val) => setState(() => _searchQuery = val),
                        decoration: InputDecoration(
                          hintText: loc.projectsSearchHint,
                          hintStyle: TextStyle(
                            color: theme.colorScheme.onSurface.withOpacity(0.4),
                            fontSize: 14,
                          ),
                          prefixIcon: Icon(
                            Iconsax.search_normal,
                            size: 20,
                            color: theme.colorScheme.onSurface.withOpacity(0.4),
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 14,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    // Filter Chips
                    SizedBox(
                      height: 42,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _filters.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemBuilder: (ctx, i) {
                          final isSelected = _selectedFilter == i;
                          return GestureDetector(
                            onTap: () => setState(() => _selectedFilter = i),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.primary
                                    : theme.colorScheme.surface,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: isSelected
                                    ? [
                                        BoxShadow(
                                          color: AppColors.primary.withOpacity(
                                            0.3,
                                          ),
                                          blurRadius: 8,
                                          offset: const Offset(0, 2),
                                        ),
                                      ]
                                    : [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.04),
                                          blurRadius: 4,
                                        ),
                                      ],
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    _filterIcons[i],
                                    size: 16,
                                    color: isSelected
                                        ? Colors.white
                                        : theme.colorScheme.onSurface
                                              .withOpacity(0.6),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    _filters[i],
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: isSelected
                                          ? Colors.white
                                          : theme.colorScheme.onSurface
                                                .withOpacity(0.7),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),

            // ===== PROJECT LISTINGS =====
            Expanded(
              child: filtered.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Iconsax.building_4,
                            size: 80,
                            color: theme.colorScheme.onSurface.withOpacity(
                              0.15,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            loc.noProjectsFound,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: theme.colorScheme.onSurface.withOpacity(
                                0.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 100),
                      itemCount: filtered.length,
                      itemBuilder: (ctx, i) =>
                          _buildProjectCard(theme, loc, filtered[i]),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectCard(
    ThemeData theme,
    AppLocalizations loc,
    _ProjectItem project,
  ) {
    final priceFormatted = _formatPrice(project.price);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Project Image
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(18),
                ),
                child: Image.network(
                  project.imageUrl,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      height: 200,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: _getGradientForType(project.type),
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                              : null,
                          color: Colors.white70,
                          strokeWidth: 2,
                        ),
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 200,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: _getGradientForType(project.type),
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Center(
                        child: Icon(
                          _getIconForType(project.type),
                          size: 60,
                          color: Colors.white.withOpacity(0.3),
                        ),
                      ),
                    );
                  },
                ),
              ),
              // Sale badge
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    loc.projectForSale,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              // Featured badge
              if (project.isFeatured)
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.secondary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Iconsax.star1, size: 12, color: Colors.white),
                        SizedBox(width: 4),
                        Text(
                          'مميز',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              // Type badge
              Positioned(
                bottom: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    project.type,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
          // Content
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        project.title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        FavoritesService().toggle(_toProperty(project));
                        setState(() {});
                      },
                      child: Icon(
                        FavoritesService().isFavorite(project.imageUrl)
                            ? Iconsax.heart5
                            : Iconsax.heart,
                        size: 20,
                        color: FavoritesService().isFavorite(project.imageUrl)
                            ? Colors.red
                            : theme.colorScheme.onSurface.withOpacity(0.3),
                      ),
                    ),
                    const SizedBox(width: 12),
                    GestureDetector(
                      onTap: () {
                        SharePlus.instance.share(
                          ShareParams(
                            text:
                                '${project.title}\n${project.location}\nالسعر: ${_formatPrice(project.price)} ر.س',
                          ),
                        );
                      },
                      child: Icon(
                        Iconsax.share,
                        size: 20,
                        color: theme.colorScheme.onSurface.withOpacity(0.3),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(
                      Iconsax.location,
                      size: 14,
                      color: theme.colorScheme.onSurface.withOpacity(0.5),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        project.location,
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.colorScheme.onSurface.withOpacity(0.5),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      'متبقي ${project.availableUnits} وحدة',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: project.availableUnits <= 2
                            ? AppColors.error
                            : project.availableUnits <= 5
                            ? AppColors.warning
                            : AppColors.success,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Project specs
                Row(
                  children: [
                    _specChip(
                      theme,
                      Iconsax.ruler,
                      '${project.area.toInt()} ${loc.sqm}',
                    ),
                    if (project.rooms > 0) ...[
                      const SizedBox(width: 10),
                      _specChip(
                        theme,
                        Iconsax.house,
                        '${project.rooms} ${loc.projectRooms}',
                      ),
                    ],
                    if (project.bathrooms > 0) ...[
                      const SizedBox(width: 10),
                      _specChip(
                        theme,
                        Icons.bathtub_outlined,
                        '${project.bathrooms}',
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 14),
                // Price & Action
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '$priceFormatted ${loc.sar}',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary,
                      ),
                    ),
                    Row(
                      children: [
                        _actionButton(
                          theme,
                          Iconsax.call,
                          loc.projectContact,
                          AppColors.success,
                        ),
                        const SizedBox(width: 8),
                        _actionButton(
                          theme,
                          Iconsax.eye,
                          loc.projectDetails,
                          AppColors.primary,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _specChip(ThemeData theme, IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: theme.colorScheme.onSurface.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 14,
            color: theme.colorScheme.onSurface.withOpacity(0.5),
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: theme.colorScheme.onSurface.withOpacity(0.6),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionButton(
    ThemeData theme,
    IconData icon,
    String label,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _headerIcon(
    BuildContext context,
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
                BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8),
              ],
            ),
            child: Icon(
              icon,
              size: 20,
              color: theme.colorScheme.onSurface.withOpacity(0.6),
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

  String _formatPrice(double price) {
    if (price >= 1000000) {
      final m = price / 1000000;
      return m == m.toInt().toDouble()
          ? '${m.toInt()},000,000'
          : '${m.toStringAsFixed(1)} مليون';
    }
    return price.toInt().toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]},',
    );
  }

  List<Color> _getGradientForType(String type) {
    switch (type) {
      case 'شقق':
        return [const Color(0xFF1565C0), const Color(0xFF42A5F5)];
      case 'فلل':
        return [const Color(0xFF2E7D32), const Color(0xFF66BB6A)];
      case 'عمائر':
        return [const Color(0xFF6A1B9A), const Color(0xFFAB47BC)];
      case 'أراضي':
        return [const Color(0xFFE65100), const Color(0xFFFF9800)];
      default:
        return [const Color(0xFF1565C0), const Color(0xFF42A5F5)];
    }
  }

  IconData _getIconForType(String type) {
    switch (type) {
      case 'شقق':
        return Iconsax.building;
      case 'فلل':
        return Iconsax.house;
      case 'عمائر':
        return Iconsax.buildings;
      case 'أراضي':
        return Iconsax.map;
      default:
        return Iconsax.building_4;
    }
  }
}
