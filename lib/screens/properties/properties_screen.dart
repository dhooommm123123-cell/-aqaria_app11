import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/dummy_data.dart';
import '../../core/localization/app_localizations.dart';
import '../../models/property_model.dart';
import '../../services/favorites_service.dart';
import '../../services/user_ads_service.dart';
import '../property_details/property_details_screen.dart';
import 'add_property_screen.dart';
import '../messages/messages_screen.dart';
import '../notifications/notifications_screen.dart';

class PropertiesScreen extends StatefulWidget {
  const PropertiesScreen({super.key});

  @override
  State<PropertiesScreen> createState() => _PropertiesScreenState();
}

class _PropertiesScreenState extends State<PropertiesScreen> {
  String _selectedType = 'الجميع';
  String _selectedListingType = 'شراء'; // شراء / إيجار / حجز
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  final _adsService = UserAdsService();
  bool _showMap = false;

  @override
  void initState() {
    super.initState();
    _adsService.addListener(_onAdsChanged);
  }

  void _onAdsChanged() {
    if (mounted) setState(() {});
  }

  Property? _selectedMapProperty;
  int _mapStyle = 0;
  static const _mapTiles = [
    'https://{s}.tile.openstreetmap.fr/hot/{z}/{x}/{y}.png',
    'https://{s}.basemaps.cartocdn.com/rastertiles/voyager/{z}/{x}/{y}@2x.png',
    'https://{s}.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}@2x.png',
    'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}',
  ];
  static const _mapSubdomains = [
    ['a', 'b', 'c'],
    ['a', 'b', 'c', 'd'],
    ['a', 'b', 'c', 'd'],
    <String>[],
  ];
  static const _mapStyleNames = [
    '\u0639\u0627\u062f\u064a',
    '\u0645\u0644\u0648\u0646',
    '\u062f\u0627\u0643\u0646',
    '\u0642\u0645\u0631\u064a',
  ];
  static const _mapStyleIcons = [
    Icons.map_outlined,
    Icons.palette_outlined,
    Icons.dark_mode,
    Icons.satellite_alt,
  ];

  List<Property> get _filteredProperties {
    final allProperties = [
      ...DummyData.properties,
      ...UserAdsService().approvedAds,
    ];
    return allProperties.where((p) {
      final matchesType = _selectedType == 'الجميع' || p.type == _selectedType;
      final matchesSearch =
          _searchQuery.isEmpty ||
          p.title.contains(_searchQuery) ||
          p.location.contains(_searchQuery) ||
          p.type.contains(_searchQuery);
      // Map listing type filter
      final listingFilter = _selectedListingType == 'شراء'
          ? 'للبيع'
          : _selectedListingType == 'إيجار'
          ? 'للإيجار'
          : 'للحجز';
      final matchesListing = p.listingType == listingFilter;
      return matchesType && matchesSearch && matchesListing;
    }).toList();
  }

  @override
  void dispose() {
    _adsService.removeListener(_onAdsChanged);
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filtered = _filteredProperties;
    final loc = AppLocalizations.of(context);

    return Scaffold(
      body: Column(
        children: [
          // ===== TOP HEADER =====
          Container(
            color: theme.scaffoldBackgroundColor.withOpacity(0.75),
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
                      loc.propertiesTitle,
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  _headerIconBtn(
                    theme,
                    Iconsax.message,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const MessagesScreen()),
                    ),
                  ),
                  const SizedBox(width: 8),
                  _headerIconBtn(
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
          // ===== SEARCH BAR ROW =====
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Row(
              children: [
                // Filter button
                _actionButton(theme, Iconsax.setting_4),
                const SizedBox(width: 8),
                // Map button
                _mapToggleButton(theme),
                const SizedBox(width: 8),
                // Location button
                _actionButton(theme, Iconsax.location),
                const SizedBox(width: 8),
                // Search bar
                Expanded(
                  child: Container(
                    height: 46,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: theme.colorScheme.onSurface.withOpacity(0.08),
                      ),
                    ),
                    child: TextField(
                      controller: _searchController,
                      onChanged: (v) => setState(() => _searchQuery = v),
                      textAlign: TextAlign.right,
                      textDirection: TextDirection.rtl,
                      decoration: InputDecoration(
                        hintText: 'بحث',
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
                          horizontal: 14,
                          vertical: 13,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // ===== TYPE FILTER CHIPS + ADD BUTTON =====
          SizedBox(
            height: 42,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                // Add property button
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AddPropertyScreen(),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      children: [
                        Text(
                          'أضف عقار',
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
                const SizedBox(width: 8),
                _typeChip('الجميع', Iconsax.category, theme),
                const SizedBox(width: 8),
                _typeChip('فيلا', Iconsax.house, theme),
                const SizedBox(width: 8),
                _typeChip('عمارة', Iconsax.building, theme),
                const SizedBox(width: 8),
                _typeChip('شقة', Iconsax.home_2, theme),
                const SizedBox(width: 8),
                _typeChip('أرض', Iconsax.map_1, theme),
                const SizedBox(width: 8),
                _typeChip('مكتب', Iconsax.briefcase, theme),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // ===== LISTING TYPE TABS (شراء / إيجار / حجز) =====
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              height: 48,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: theme.colorScheme.onSurface.withOpacity(0.08),
                ),
              ),
              child: Row(
                children: [
                  _listingTab(theme, 'شراء'),
                  _listingTab(theme, 'إيجار'),
                  _listingTab(theme, 'حجز'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // ===== MAP VIEW or LIST VIEW =====
          if (_showMap) ...[
            // Map
            Expanded(
              child: Stack(
                children: [
                  FlutterMap(
                    options: MapOptions(
                      initialCenter: const LatLng(24.7136, 46.6753),
                      initialZoom: 12.8,
                      onTap: (_, __) =>
                          setState(() => _selectedMapProperty = null),
                    ),
                    children: [
                      TileLayer(
                        urlTemplate: _mapTiles[_mapStyle],
                        subdomains: _mapSubdomains[_mapStyle],
                        userAgentPackageName: 'com.aqari.app',
                        maxZoom: 19,
                      ),
                      MarkerLayer(
                        markers: filtered
                            .map(
                              (p) => Marker(
                                point: LatLng(p.latitude, p.longitude),
                                width: 120,
                                height: 50,
                                child: GestureDetector(
                                  onTap: () =>
                                      setState(() => _selectedMapProperty = p),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          gradient: AppColors.primaryGradient,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          border: Border.all(
                                            color: Colors.white,
                                            width: 2,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(
                                                0.3,
                                              ),
                                              blurRadius: 6,
                                              offset: const Offset(0, 3),
                                            ),
                                          ],
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(
                                              Iconsax.building,
                                              size: 14,
                                              color: Colors.white,
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              _formatPrice(p.price),
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 11,
                                                fontWeight: FontWeight.w800,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      // Arrow
                                      CustomPaint(
                                        size: const Size(12, 6),
                                        painter: _TrianglePainter(
                                          color: AppColors.primary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ), // ===== MAP STYLE SWITCHER =====
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.12),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: List.generate(
                          4,
                          (i) => GestureDetector(
                            onTap: () => setState(() => _mapStyle = i),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 7,
                              ),
                              decoration: BoxDecoration(
                                color: _mapStyle == i
                                    ? AppColors.primary
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(9),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    _mapStyleIcons[i],
                                    size: 15,
                                    color: _mapStyle == i
                                        ? Colors.white
                                        : Colors.grey.shade600,
                                  ),
                                  if (_mapStyle == i) ...[
                                    const SizedBox(width: 4),
                                    Text(
                                      _mapStyleNames[i],
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ), // Bottom property card
                  if (_selectedMapProperty != null)
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: _buildMapPropertyCard(
                        theme,
                        _selectedMapProperty!,
                      ),
                    ),
                ],
              ),
            ),
          ] else ...[
            // Results count
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  '${filtered.length} عقار متاح',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface.withOpacity(0.55),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            // Properties list
            Expanded(
              child: filtered.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Iconsax.building,
                            size: 64,
                            color: theme.colorScheme.onSurface.withOpacity(
                              0.15,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            'لا توجد عقارات',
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
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: filtered.length,
                      itemBuilder: (context, index) =>
                          _buildPropertyCard(theme, filtered[index]),
                    ),
            ),
          ],
        ],
      ),
    );
  }

  // ===== HEADER ICON BUTTON =====
  Widget _headerIconBtn(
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

  // ===== ACTION BUTTON (filter, location) =====
  Widget _actionButton(ThemeData theme, IconData icon) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: theme.colorScheme.onSurface.withOpacity(0.08),
          ),
        ),
        child: Icon(
          icon,
          size: 20,
          color: theme.colorScheme.onSurface.withOpacity(0.6),
        ),
      ),
    );
  }

  // ===== MAP TOGGLE BUTTON =====
  Widget _mapToggleButton(ThemeData theme) {
    return GestureDetector(
      onTap: () => setState(() {
        _showMap = !_showMap;
        _selectedMapProperty = null;
      }),
      child: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: _showMap
              ? theme.colorScheme.primary
              : theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _showMap
                ? theme.colorScheme.primary
                : theme.colorScheme.onSurface.withOpacity(0.08),
          ),
        ),
        child: Icon(
          _showMap ? Iconsax.menu_1 : Iconsax.map,
          size: 20,
          color: _showMap
              ? Colors.white
              : theme.colorScheme.onSurface.withOpacity(0.6),
        ),
      ),
    );
  }

  // ===== MAP PROPERTY CARD =====
  Widget _buildMapPropertyCard(ThemeData theme, Property p) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => PropertyDetailsScreen(property: p)),
      ),
      child: Container(
        margin: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: 16,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: p.listingType == 'للبيع'
                                ? AppColors.badgeSale.withOpacity(0.1)
                                : AppColors.badgeRent.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            p.listingType,
                            style: TextStyle(
                              color: p.listingType == 'للبيع'
                                  ? AppColors.badgeSale
                                  : AppColors.badgeRent,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        if (p.isFeatured)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.warning.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              'عرض خاص',
                              style: TextStyle(
                                color: AppColors.warning,
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      p.title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Iconsax.location,
                          size: 13,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            p.location,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurface.withOpacity(
                                0.55,
                              ),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        _specItem(theme, Iconsax.ruler, '${p.area}'),
                        const SizedBox(width: 8),
                        _specItem(theme, Iconsax.drop, '${p.bathrooms}'),
                        const SizedBox(width: 8),
                        _specItem(theme, Icons.bed_outlined, '${p.bedrooms}'),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      p.priceLabel,
                      style: TextStyle(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(16),
              ),
              child: CachedNetworkImage(
                imageUrl: p.images.first,
                width: 120,
                height: 145,
                fit: BoxFit.cover,
                placeholder: (_, __) => Container(
                  width: 120,
                  height: 145,
                  color: theme.colorScheme.onSurface.withOpacity(0.05),
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
                errorWidget: (_, __, ___) => Container(
                  width: 120,
                  height: 145,
                  color: theme.colorScheme.onSurface.withOpacity(0.05),
                  child: Icon(
                    Iconsax.image,
                    size: 30,
                    color: theme.colorScheme.onSurface.withOpacity(0.2),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== TYPE CHIP =====
  Widget _typeChip(String label, IconData icon, ThemeData theme) {
    final isActive = _selectedType == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedType = label),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          gradient: isActive ? AppColors.primaryGradient : null,
          color: isActive ? null : theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: isActive
              ? null
              : Border.all(
                  color: theme.colorScheme.onSurface.withOpacity(0.08),
                ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: isActive
                  ? Colors.white
                  : theme.colorScheme.onSurface.withOpacity(0.5),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: isActive
                    ? Colors.white
                    : theme.colorScheme.onSurface.withOpacity(0.65),
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== LISTING TYPE TAB =====
  Widget _listingTab(ThemeData theme, String label) {
    final isActive = _selectedListingType == label;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedListingType = label),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: isActive ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(11),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isActive
                    ? AppColors.primary
                    : theme.colorScheme.onSurface.withOpacity(0.5),
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                fontSize: 15,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ===== PROPERTY CARD =====
  Widget _buildPropertyCard(ThemeData theme, Property p) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => PropertyDetailsScreen(property: p)),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Image
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(
                right: Radius.circular(16),
              ),
              child: CachedNetworkImage(
                imageUrl: p.images.first,
                width: 130,
                height: 140,
                fit: BoxFit.cover,
                placeholder: (_, __) => Container(
                  width: 130,
                  height: 140,
                  color: theme.colorScheme.onSurface.withOpacity(0.05),
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              ),
            ),
            // Details
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title + Badge row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            p.title,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 6),
                        GestureDetector(
                          onTap: () {
                            FavoritesService().toggle(p);
                            setState(() {});
                          },
                          child: Icon(
                            FavoritesService().isFavorite(p.id)
                                ? Iconsax.heart5
                                : Iconsax.heart,
                            size: 20,
                            color: FavoritesService().isFavorite(p.id)
                                ? Colors.red
                                : theme.colorScheme.onSurface.withOpacity(0.3),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    // Badge
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: p.listingType == 'للبيع'
                                ? AppColors.badgeSale.withOpacity(0.1)
                                : AppColors.badgeRent.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            p.listingType,
                            style: TextStyle(
                              color: p.listingType == 'للبيع'
                                  ? AppColors.badgeSale
                                  : AppColors.badgeRent,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    // Location
                    Row(
                      children: [
                        Icon(
                          Iconsax.location,
                          size: 13,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            p.location,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurface.withOpacity(
                                0.55,
                              ),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    // Specs row (area, bathrooms, bedrooms)
                    Row(
                      children: [
                        _specItem(theme, Iconsax.ruler, '${p.area}'),
                        const SizedBox(width: 10),
                        _specItem(theme, Iconsax.drop, '${p.bathrooms}'),
                        const SizedBox(width: 10),
                        _specItem(theme, Icons.bed_outlined, '${p.bedrooms}'),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Type + Price row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            p.type,
                            style: TextStyle(
                              color: theme.colorScheme.primary,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Text(
                          p.priceLabel,
                          style: TextStyle(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w800,
                            fontSize: 13,
                          ),
                        ),
                      ],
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

  // ===== SPEC ITEM =====
  Widget _specItem(ThemeData theme, IconData icon, String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 14,
          color: theme.colorScheme.onSurface.withOpacity(0.4),
        ),
        const SizedBox(width: 3),
        Text(
          value,
          style: TextStyle(
            color: theme.colorScheme.onSurface.withOpacity(0.55),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // ===== FORMAT PRICE =====
  String _formatPrice(double price) {
    if (price >= 1000000) {
      final m = price / 1000000;
      return '${m.toStringAsFixed(m.truncateToDouble() == m ? 0 : 1)}M';
    } else if (price >= 1000) {
      final k = price / 1000;
      return '${k.toStringAsFixed(k.truncateToDouble() == k ? 0 : 0)}K';
    }
    return price.toStringAsFixed(0);
  }
}

// ===== TRIANGLE PAINTER =====
class _TrianglePainter extends CustomPainter {
  final Color color;
  _TrianglePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final path = ui.Path()
      ..moveTo(0, 0)
      ..lineTo(size.width / 2, size.height)
      ..lineTo(size.width, 0)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
