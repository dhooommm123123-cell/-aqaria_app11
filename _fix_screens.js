const fs = require('fs');
const path = require('path');

const base = 'C:\\Users\\prns-\\Desktop\\aqari_app\\lib';

// Ensure directories exist
const dirs = [
  path.join(base, 'screens', 'auth'),
  path.join(base, 'screens', 'home'),
  path.join(base, 'screens', 'property_details'),
  path.join(base, 'screens', 'projects'),
  path.join(base, 'core', 'constants'),
];
dirs.forEach(d => fs.mkdirSync(d, { recursive: true }));

// File 3: home_screen.dart
fs.writeFileSync(path.join(base, 'screens', 'home', 'home_screen.dart'), `import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/dummy_data.dart';
import '../../models/property_model.dart';
import '../property_details/property_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedFilter = '\u0627\u0644\u062c\u0645\u064a\u0639';
  final _searchController = TextEditingController();

  List<Property> get _filteredProperties {
    final query = _searchController.text.trim().toLowerCase();
    return DummyData.properties.where((p) {
      final matchesFilter = _selectedFilter == '\u0627\u0644\u062c\u0645\u064a\u0639' || p.type == _selectedFilter;
      final matchesSearch = query.isEmpty ||
          p.title.toLowerCase().contains(query) ||
          p.location.toLowerCase().contains(query);
      return matchesFilter && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildHeader(theme)),
            SliverToBoxAdapter(child: _buildSearchBar(theme)),
            SliverToBoxAdapter(child: _buildCategories(theme)),
            SliverToBoxAdapter(child: _buildSectionTitle(theme, '\u0627\u0644\u0639\u0642\u0627\u0631\u0627\u062a \u0627\u0644\u0645\u0645\u064a\u0632\u0629', '\u0639\u0631\u0636 \u0627\u0644\u0643\u0644')),
            SliverToBoxAdapter(child: _buildFeaturedCarousel(theme)),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(child: Text('\${_filteredProperties.length} \u0639\u0642\u0627\u0631 \u0645\u062a\u0627\u062d', style: theme.textTheme.titleLarge)),
                    Icon(Iconsax.filter, size: 20, color: theme.colorScheme.primary),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => _buildPropertyCard(theme, _filteredProperties[index]),
                  childCount: _filteredProperties.length,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Row(
        children: [
          Container(
            width: 42, height: 42,
            decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(12)),
            child: const Center(child: Text('\u0639', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800))),
          ),
          const SizedBox(width: 10),
          Text('\u0639\u0642\u0627\u0631\u064a', style: theme.textTheme.headlineSmall),
          const Spacer(),
          _headerIcon(Iconsax.notification, badge: '2'),
          const SizedBox(width: 8),
          _headerIcon(Iconsax.message, badge: '5'),
          const SizedBox(width: 8),
          _headerIcon(Iconsax.shopping_cart),
        ],
      ),
    );
  }

  Widget _headerIcon(IconData icon, {String? badge}) {
    return Stack(
      children: [
        Container(
          width: 40, height: 40,
          decoration: BoxDecoration(color: Theme.of(context).colorScheme.surface, borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, size: 20),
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
    );
  }

  Widget _buildSearchBar(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))],
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: '\u0627\u0628\u062d\u062b \u0639\u0646 \u0639\u0642\u0627\u0631...',
                  hintStyle: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.4)),
                  border: InputBorder.none,
                  prefixIcon: Icon(Iconsax.search_normal, size: 20, color: theme.colorScheme.primary),
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 50, height: 50,
            decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(14)),
            child: const Icon(Iconsax.setting_4, color: Colors.white, size: 22),
          ),
        ],
      ),
    );
  }

  Widget _buildCategories(ThemeData theme) {
    final cats = DummyData.categories;
    return SizedBox(
      height: 50,
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
        scrollDirection: Axis.horizontal,
        itemCount: cats.length,
        itemBuilder: (context, index) {
          final cat = cats[index];
          final isActive = _selectedFilter == cat['name'];
          return Padding(
            padding: const EdgeInsets.only(left: 8),
            child: GestureDetector(
              onTap: () => setState(() => _selectedFilter = cat['name']),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: const EdgeInsets.symmetric(horizontal: 18),
                decoration: BoxDecoration(
                  gradient: isActive ? AppColors.primaryGradient : null,
                  color: isActive ? null : theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Center(
                  child: Text(cat['name'], style: TextStyle(
                    color: isActive ? Colors.white : theme.colorScheme.onSurface.withOpacity(0.7),
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                    fontSize: 13,
                  )),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionTitle(ThemeData theme, String title, String action) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(child: Text(title, style: theme.textTheme.titleLarge)),
          Text(action, style: TextStyle(color: theme.colorScheme.primary, fontSize: 13, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildFeaturedCarousel(ThemeData theme) {
    final featured = DummyData.properties.where((p) => p.isFeatured).toList();
    return SizedBox(
      height: 220,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: featured.length,
        itemBuilder: (context, index) {
          final p = featured[index];
          return GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => PropertyDetailsScreen(property: p))),
            child: Container(
              width: 300,
              margin: const EdgeInsets.only(left: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                image: DecorationImage(image: CachedNetworkImageProvider(p.images.first), fit: BoxFit.cover),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Colors.black.withOpacity(0.75)]),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: p.listingType == '\u0644\u0644\u0628\u064a\u0639' ? AppColors.badgeSale : AppColors.badgeRent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(p.listingType, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
                    ),
                    const Spacer(),
                    Text(p.title, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700), maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Iconsax.location, size: 14, color: Colors.white70),
                        const SizedBox(width: 4),
                        Flexible(child: Text(p.location, style: const TextStyle(color: Colors.white70, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(p.priceLabel, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPropertyCard(ThemeData theme, Property p) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => PropertyDetailsScreen(property: p))),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(right: Radius.circular(16)),
              child: CachedNetworkImage(imageUrl: p.images.first, width: 120, height: 120, fit: BoxFit.cover),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: p.listingType == '\u0644\u0644\u0628\u064a\u0639' ? AppColors.badgeSale.withOpacity(0.1) : AppColors.badgeRent.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(p.listingType, style: TextStyle(color: p.listingType == '\u0644\u0644\u0628\u064a\u0639' ? AppColors.badgeSale : AppColors.badgeRent, fontSize: 10, fontWeight: FontWeight.w700)),
                        ),
                        const SizedBox(width: 6),
                        if (p.isVerified) const Icon(Icons.verified, size: 16, color: AppColors.primary),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(p.title, style: theme.textTheme.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Iconsax.location, size: 13, color: theme.colorScheme.onSurface.withOpacity(0.5)),
                        const SizedBox(width: 4),
                        Flexible(child: Text(p.location, style: theme.textTheme.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _specChip(Iconsax.ruler, '\${p.area.toInt()}'),
                        const SizedBox(width: 6),
                        _specChip(Icons.king_bed_outlined, '\${p.bedrooms}'),
                        const SizedBox(width: 6),
                        _specChip(Icons.bathtub_outlined, '\${p.bathrooms}'),
                        const Spacer(),
                        Flexible(child: Text(p.priceLabel, style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.w800, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis)),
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

  Widget _specChip(IconData icon, String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: AppColors.textSecondaryLight),
        const SizedBox(width: 2),
        Text(value, style: const TextStyle(fontSize: 11, color: AppColors.textSecondaryLight)),
      ],
    );
  }
}
`, 'utf8');

console.log('OK: home_screen.dart');

// File 4: property_details_screen.dart
fs.writeFileSync(path.join(base, 'screens', 'property_details', 'property_details_screen.dart'), `import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/theme/app_colors.dart';
import '../../models/property_model.dart';

class PropertyDetailsScreen extends StatefulWidget {
  final Property property;
  const PropertyDetailsScreen({super.key, required this.property});

  @override
  State<PropertyDetailsScreen> createState() => _PropertyDetailsScreenState();
}

class _PropertyDetailsScreenState extends State<PropertyDetailsScreen> {
  int _currentImageIndex = 0;
  bool _isFavorite = false;
  final PageController _pageController = PageController();

  Property get p => widget.property;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            leading: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.black.withOpacity(0.3), shape: BoxShape.circle),
                child: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
              ),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.black.withOpacity(0.3), shape: BoxShape.circle),
                  child: Icon(_isFavorite ? Icons.favorite : Icons.favorite_border, color: _isFavorite ? Colors.red : Colors.white, size: 20),
                ),
                onPressed: () => setState(() => _isFavorite = !_isFavorite),
              ),
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.black.withOpacity(0.3), shape: BoxShape.circle),
                  child: const Icon(Icons.share, color: Colors.white, size: 20),
                ),
                onPressed: () {},
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  PageView.builder(
                    controller: _pageController,
                    itemCount: p.images.length,
                    onPageChanged: (i) => setState(() => _currentImageIndex = i),
                    itemBuilder: (context, index) => CachedNetworkImage(imageUrl: p.images[index], fit: BoxFit.cover, width: double.infinity),
                  ),
                  Positioned(
                    bottom: 16, left: 0, right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(p.images.length, (i) => Container(
                        width: i == _currentImageIndex ? 24 : 8, height: 8,
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        decoration: BoxDecoration(color: i == _currentImageIndex ? Colors.white : Colors.white.withOpacity(0.5), borderRadius: BorderRadius.circular(4)),
                      )),
                    ),
                  ),
                  Positioned(
                    top: 100, right: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(color: p.listingType == '\u0644\u0644\u0628\u064a\u0639' ? AppColors.badgeSale : AppColors.badgeRent, borderRadius: BorderRadius.circular(8)),
                      child: Text(p.listingType, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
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
                  Text(p.title, style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 8),
                  Text(p.priceLabel, style: TextStyle(color: theme.colorScheme.primary, fontSize: 22, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  Row(children: [
                    Icon(Iconsax.location, size: 16, color: theme.colorScheme.onSurface.withOpacity(0.5)),
                    const SizedBox(width: 4),
                    Flexible(child: Text(p.location, style: theme.textTheme.bodyMedium)),
                  ]),
                  const SizedBox(height: 24),
                  Text('\u0627\u0644\u0645\u0648\u0627\u0635\u0641\u0627\u062a', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 12),
                  Row(children: [
                    Expanded(child: _specCard(theme, Iconsax.ruler, '\${p.area.toInt()} \u0645\u00B2', '\u0627\u0644\u0645\u0633\u0627\u062d\u0629')),
                    const SizedBox(width: 10),
                    Expanded(child: _specCard(theme, Icons.king_bed_outlined, '\${p.bedrooms}', '\u063A\u0631\u0641 \u0627\u0644\u0646\u0648\u0645')),
                    const SizedBox(width: 10),
                    Expanded(child: _specCard(theme, Icons.bathtub_outlined, '\${p.bathrooms}', '\u062f\u0648\u0631\u0627\u062a \u0627\u0644\u0645\u064a\u0627\u0647')),
                    const SizedBox(width: 10),
                    Expanded(child: _specCard(theme, Iconsax.house, '\${p.livingRooms}', '\u0635\u0627\u0644\u0627\u062a')),
                  ]),
                  const SizedBox(height: 24),
                  Text('\u0627\u0644\u0648\u0635\u0641', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(p.description, style: theme.textTheme.bodyMedium?.copyWith(height: 1.6)),
                  const SizedBox(height: 24),
                  Text('\u0627\u0644\u0645\u0639\u0644\u0646', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]),
                    child: Row(children: [
                      CircleAvatar(radius: 28, backgroundImage: NetworkImage(p.agentAvatar)),
                      const SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(children: [
                          Flexible(child: Text(p.agentName, style: theme.textTheme.titleMedium)),
                          if (p.isVerified) ...[const SizedBox(width: 6), const Icon(Icons.verified, size: 18, color: AppColors.primary)],
                        ]),
                        const SizedBox(height: 4),
                        Text('\u0648\u0643\u064a\u0644 \u0639\u0642\u0627\u0631\u064a', style: theme.textTheme.bodySmall),
                      ])),
                    ]),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: theme.colorScheme.surface, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))]),
        child: SafeArea(
          child: Row(children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Iconsax.call, size: 18),
                label: const Text('\u0627\u062a\u0635\u0627\u0644'),
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Iconsax.message, size: 18),
                label: const Text('\u0648\u0627\u062a\u0633\u0627\u0628'),
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF25D366), foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _specCard(ThemeData theme, IconData icon, String value, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)]),
      child: Column(children: [
        Icon(icon, size: 22, color: theme.colorScheme.primary),
        const SizedBox(height: 6),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
        const SizedBox(height: 3),
        Text(label, style: TextStyle(fontSize: 10, color: theme.colorScheme.onSurface.withOpacity(0.5))),
      ]),
    );
  }
}
`, 'utf8');

console.log('OK: property_details_screen.dart');

// File 5: projects_screen.dart
fs.writeFileSync(path.join(base, 'screens', 'projects', 'projects_screen.dart'), `import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              Text('\u0627\u0644\u0645\u0634\u0627\u0631\u064a\u0639', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text('\u0623\u062d\u062f\u062b \u0627\u0644\u0645\u0634\u0627\u0631\u064a\u0639 \u0627\u0644\u0639\u0642\u0627\u0631\u064a\u0629 \u0642\u064a\u062f \u0627\u0644\u062a\u0646\u0641\u064a\u0630', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withOpacity(0.6))),
              const SizedBox(height: 24),
              _projectCard(theme, '\u0645\u0634\u0631\u0648\u0639 \u0648\u0627\u062d\u0629 \u0627\u0644\u0646\u062e\u064a\u0644', '\u0627\u0644\u0631\u064a\u0627\u0636 - \u062d\u064a \u0627\u0644\u0646\u062e\u064a\u0644', 75, '1,200,000 - 2,500,000 \u0631\u064a\u0627\u0644', 'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=800'),
              _projectCard(theme, '\u0623\u0628\u0631\u0627\u062c \u0627\u0644\u0645\u0645\u0644\u0643\u0629 \u0627\u0644\u0633\u0643\u0646\u064a\u0629', '\u062c\u062f\u0629 - \u0627\u0644\u0643\u0648\u0631\u0646\u064a\u0634', 45, '800,000 - 1,800,000 \u0631\u064a\u0627\u0644', 'https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=800'),
              _projectCard(theme, '\u0645\u062c\u0645\u0639 \u0627\u0644\u064a\u0627\u0633\u0645\u064a\u0646', '\u0627\u0644\u0631\u064a\u0627\u0636 - \u062d\u064a \u0627\u0644\u064a\u0627\u0633\u0645\u064a\u0646', 90, '650,000 - 1,100,000 \u0631\u064a\u0627\u0644', 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800'),
              _projectCard(theme, '\u062d\u064a \u0627\u0644\u0645\u0631\u0648\u062c \u0627\u0644\u062c\u062f\u064a\u062f', '\u0627\u0644\u062f\u0645\u0627\u0645 - \u062d\u064a \u0627\u0644\u0645\u0631\u0648\u062c', 30, '500,000 - 900,000 \u0631\u064a\u0627\u0644', 'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800'),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  Widget _projectCard(ThemeData theme, String title, String location, int progress, String priceRange, String imageUrl) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(18), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 12, offset: const Offset(0, 4))]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            child: Stack(children: [
              Image.network(imageUrl, height: 160, width: double.infinity, fit: BoxFit.cover),
              Positioned(
                top: 12, right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(color: progress >= 75 ? AppColors.success : (progress >= 40 ? AppColors.warning : AppColors.primary), borderRadius: BorderRadius.circular(8)),
                  child: Text('\$progress% \u0645\u0643\u062a\u0645\u0644', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
                ),
              ),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleLarge),
                const SizedBox(height: 6),
                Row(children: [
                  Icon(Iconsax.location, size: 14, color: theme.colorScheme.onSurface.withOpacity(0.5)),
                  const SizedBox(width: 4),
                  Text(location, style: theme.textTheme.bodySmall),
                ]),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: progress / 100,
                    backgroundColor: theme.colorScheme.onSurface.withOpacity(0.1),
                    valueColor: AlwaysStoppedAnimation(progress >= 75 ? AppColors.success : (progress >= 40 ? AppColors.warning : AppColors.primary)),
                    minHeight: 8,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('\u0646\u0637\u0627\u0642 \u0627\u0644\u0623\u0633\u0639\u0627\u0631', style: theme.textTheme.bodySmall),
                    Flexible(child: Text(priceRange, style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.w700, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
`, 'utf8');

console.log('OK: projects_screen.dart');
console.log('Script 2 complete: 3 files written');
