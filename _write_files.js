const fs = require('fs');
const path = require('path');

const base = 'C:\\Users\\prns-\\Desktop\\aqari_app\\lib';

const files = {};

// ===== main.dart =====
files['main.dart'] = `import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'blocs/theme/theme_cubit.dart';
import 'core/theme/app_theme.dart';
import 'screens/auth/login_screen.dart';

void main() {
  runApp(const AqariApp());
}

class AqariApp extends StatelessWidget {
  const AqariApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ThemeCubit(),
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp(
            title: 'عقاري',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeMode,
            locale: const Locale('ar', 'SA'),
            home: const LoginScreen(),
            builder: (context, child) {
              return Directionality(
                textDirection: TextDirection.rtl,
                child: child!,
              );
            },
          );
        },
      ),
    );
  }
}
`;

// ===== dummy_data.dart =====
files[path.join('core', 'constants', 'dummy_data.dart')] = `import '../../models/property_model.dart';

class DummyData {
  static List<Property> get properties => [
        Property(
          id: '1',
          title: 'شقة فاخرة في حي النخيل',
          description: 'شقة فاخرة بتصميم عصري، تشطيب سوبر ديلوكس، قريبة من جميع الخدمات. تتميز بإطلالة رائعة ومواقف سيارات خاصة.',
          type: 'شقة',
          listingType: 'للبيع',
          price: 850000,
          priceLabel: '850,000 ريال',
          location: 'حي النخيل، الرياض',
          city: 'الرياض',
          neighborhood: 'حي النخيل',
          area: 180,
          bedrooms: 3,
          bathrooms: 2,
          livingRooms: 2,
          images: [
            'https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=800',
            'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800',
            'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=800',
          ],
          agentId: 'a1',
          agentName: 'أحمد العتيبي',
          agentPhone: '+966501234567',
          agentAvatar: 'https://i.pravatar.cc/150?img=11',
          isVerified: true,
          isFeatured: true,
          createdAt: DateTime.now().subtract(const Duration(days: 2)),
        ),
        Property(
          id: '2',
          title: 'فيلا مع مسبح خاص',
          description: 'فيلا واسعة مع مسبح خاص وحديقة، موقع مميز في حي الملقا. تصميم حديث وتشطيبات فاخرة.',
          type: 'فيلا',
          listingType: 'للبيع',
          price: 2500000,
          priceLabel: '2,500,000 ريال',
          location: 'حي الملقا، الرياض',
          city: 'الرياض',
          neighborhood: 'حي الملقا',
          area: 450,
          bedrooms: 5,
          bathrooms: 4,
          livingRooms: 3,
          images: [
            'https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=800',
            'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800',
            'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800',
          ],
          agentId: 'a2',
          agentName: 'محمد الشمري',
          agentPhone: '+966509876543',
          agentAvatar: 'https://i.pravatar.cc/150?img=12',
          isVerified: true,
          isFeatured: true,
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
        ),
        Property(
          id: '3',
          title: 'شقة جديدة للإيجار',
          description: 'شقة جديدة بموقع ممتاز على طريق الملك فهد. قريبة من المراكز التجارية والمدارس.',
          type: 'شقة',
          listingType: 'للإيجار',
          price: 45000,
          priceLabel: '45,000 ريال/سنة',
          location: 'طريق الملك فهد، الرياض',
          city: 'الرياض',
          neighborhood: 'طريق الملك فهد',
          area: 150,
          bedrooms: 2,
          bathrooms: 2,
          livingRooms: 1,
          images: [
            'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=800',
            'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800',
          ],
          agentId: 'a3',
          agentName: 'خالد السبيعي',
          agentPhone: '+966505551234',
          agentAvatar: 'https://i.pravatar.cc/150?img=13',
          isVerified: false,
          isFeatured: false,
          createdAt: DateTime.now().subtract(const Duration(days: 5)),
        ),
        Property(
          id: '4',
          title: 'عمارة تجارية حديثة',
          description: 'عمارة تجارية 4 طوابق بموقع استراتيجي في حي العليا. مناسبة للاستثمار.',
          type: 'عمارة',
          listingType: 'للبيع',
          price: 5200000,
          priceLabel: '5,200,000 ريال',
          location: 'حي العليا، الرياض',
          city: 'الرياض',
          neighborhood: 'حي العليا',
          area: 800,
          bedrooms: 10,
          bathrooms: 6,
          livingRooms: 0,
          images: [
            'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=800',
            'https://images.unsplash.com/photo-1497366216548-37526070297c?w=800',
          ],
          agentId: 'a1',
          agentName: 'أحمد العتيبي',
          agentPhone: '+966501234567',
          agentAvatar: 'https://i.pravatar.cc/150?img=11',
          isVerified: true,
          isFeatured: false,
          createdAt: DateTime.now().subtract(const Duration(days: 3)),
        ),
        Property(
          id: '5',
          title: 'فيلا عصرية مفروشة',
          description: 'فيلا عصرية مفروشة بالكامل مع حديقة ومسبح. مثالية للعائلات.',
          type: 'فيلا',
          listingType: 'للإيجار',
          price: 120000,
          priceLabel: '120,000 ريال/سنة',
          location: 'حي الياسمين، الرياض',
          city: 'الرياض',
          neighborhood: 'حي الياسمين',
          area: 350,
          bedrooms: 4,
          bathrooms: 3,
          livingRooms: 2,
          images: [
            'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800',
            'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800',
          ],
          agentId: 'a2',
          agentName: 'محمد الشمري',
          agentPhone: '+966509876543',
          agentAvatar: 'https://i.pravatar.cc/150?img=12',
          isVerified: true,
          isFeatured: true,
          createdAt: DateTime.now(),
        ),
      ];

  static List<Map<String, dynamic>> get categories => [
        {'name': 'الجميع', 'icon': 'grid_view', 'count': 5},
        {'name': 'شقة', 'icon': 'apartment', 'count': 2},
        {'name': 'فيلا', 'icon': 'villa', 'count': 2},
        {'name': 'عمارة', 'icon': 'business', 'count': 1},
        {'name': 'أرض', 'icon': 'landscape', 'count': 0},
        {'name': 'مكتب', 'icon': 'work', 'count': 0},
      ];
}
`;

// ===== home_screen.dart (with overflow fix) =====
files[path.join('screens', 'home', 'home_screen.dart')] = `import 'package:flutter/material.dart';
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
  String _selectedFilter = 'الجميع';
  final _searchController = TextEditingController();

  List<Property> get _filteredProperties {
    final query = _searchController.text.trim().toLowerCase();
    return DummyData.properties.where((p) {
      final matchesFilter = _selectedFilter == 'الجميع' || p.type == _selectedFilter;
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
            SliverToBoxAdapter(child: _buildSectionTitle(theme, 'العقارات المميزة', 'عرض الكل')),
            SliverToBoxAdapter(child: _buildFeaturedCarousel(theme)),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(child: Text('\${_filteredProperties.length} عقار متاح', style: theme.textTheme.titleLarge)),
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
            child: const Center(child: Text('ع', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800))),
          ),
          const SizedBox(width: 10),
          Text('عقاري', style: theme.textTheme.headlineSmall),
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
                  hintText: 'ابحث عن عقار...',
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
                        color: p.listingType == 'للبيع' ? AppColors.badgeSale : AppColors.badgeRent,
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
                            color: p.listingType == 'للبيع' ? AppColors.badgeSale.withOpacity(0.1) : AppColors.badgeRent.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(p.listingType, style: TextStyle(color: p.listingType == 'للبيع' ? AppColors.badgeSale : AppColors.badgeRent, fontSize: 10, fontWeight: FontWeight.w700)),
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
`;

// ===== login_screen.dart =====
files[path.join('screens', 'auth', 'login_screen.dart')] = `import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';
import '../main_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  int _selectedRole = 0; // 0 = عميل, 1 = وكيل

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 50),

              // ===== LOGO =====
              Container(
                width: 80, height: 80,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10))],
                ),
                child: const Center(child: Text('ع', style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.w800))),
              ),
              const SizedBox(height: 20),
              Text('عقاري', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              Text('مرحباً بك في منصة العقارات الأولى', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withOpacity(0.6))),

              const SizedBox(height: 36),

              // ===== ROLE SELECTOR =====
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10)],
                ),
                child: Row(
                  children: [
                    _roleTab('عميل', Iconsax.user, 0, theme),
                    _roleTab('وكيل عقاري', Iconsax.building_4, 1, theme),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // ===== EMAIL =====
              _buildTextField(
                controller: _emailController,
                hint: 'البريد الإلكتروني',
                icon: Iconsax.sms,
                theme: theme,
              ),
              const SizedBox(height: 14),

              // ===== PASSWORD =====
              _buildTextField(
                controller: _passwordController,
                hint: 'كلمة المرور',
                icon: Iconsax.lock,
                theme: theme,
                obscure: _obscurePassword,
                suffix: IconButton(
                  icon: Icon(_obscurePassword ? Iconsax.eye_slash : Iconsax.eye, size: 20),
                  onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                ),
              ),

              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: () {},
                  child: Text('نسيت كلمة المرور؟', style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.w600, fontSize: 13)),
                ),
              ),

              const SizedBox(height: 20),

              // ===== LOGIN BUTTON =====
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainScreen()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  child: const Text('تسجيل الدخول', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
                ),
              ),

              const SizedBox(height: 20),

              // ===== DIVIDER =====
              Row(
                children: [
                  Expanded(child: Divider(color: theme.dividerColor)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text('أو', style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.5), fontSize: 13)),
                  ),
                  Expanded(child: Divider(color: theme.dividerColor)),
                ],
              ),

              const SizedBox(height: 20),

              // ===== SOCIAL LOGIN =====
              Row(
                children: [
                  Expanded(child: _socialButton('جوجل', Icons.g_mobiledata, const Color(0xFFEA4335), theme)),
                  const SizedBox(width: 12),
                  Expanded(child: _socialButton('آبل', Icons.apple, Colors.black, theme)),
                ],
              ),

              const SizedBox(height: 30),

              // ===== REGISTER LINK =====
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('ليس لديك حساب؟', style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.6))),
                  TextButton(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen())),
                    child: Text('سجل الآن', style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.w700)),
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

  Widget _roleTab(String label, IconData icon, int index, ThemeData theme) {
    final isActive = _selectedRole == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedRole = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            gradient: isActive ? AppColors.primaryGradient : null,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: isActive ? Colors.white : theme.colorScheme.onSurface.withOpacity(0.5)),
              const SizedBox(width: 6),
              Text(label, style: TextStyle(
                color: isActive ? Colors.white : theme.colorScheme.onSurface.withOpacity(0.5),
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                fontSize: 13,
              )),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    required ThemeData theme,
    bool obscure = false,
    Widget? suffix,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)],
      ),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.4)),
          border: InputBorder.none,
          prefixIcon: Icon(icon, size: 20, color: theme.colorScheme.primary),
          suffixIcon: suffix,
          contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        ),
      ),
    );
  }

  Widget _socialButton(String label, IconData icon, Color color, ThemeData theme) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(width: 8),
          Text(label, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: theme.colorScheme.onSurface)),
        ],
      ),
    );
  }
}
`;

// ===== register_screen.dart =====
files[path.join('screens', 'auth', 'register_screen.dart')] = `import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';
import '../main_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  int _selectedRole = 0;
  bool _acceptTerms = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('إنشاء حساب جديد'),
        leading: IconButton(
          icon: const Icon(Iconsax.arrow_right_3),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text('أنشئ حسابك', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              Text('اختر نوع حسابك وأكمل بياناتك', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withOpacity(0.6))),

              const SizedBox(height: 24),

              // ===== ROLE SELECTOR =====
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10)],
                ),
                child: Row(
                  children: [
                    _roleTab('عميل', Iconsax.user, 0, theme),
                    _roleTab('وكيل عقاري', Iconsax.building_4, 1, theme),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // ===== NAME =====
              _buildField(_nameController, 'الاسم الكامل', Iconsax.user, theme),
              const SizedBox(height: 14),

              // ===== EMAIL =====
              _buildField(_emailController, 'البريد الإلكتروني', Iconsax.sms, theme),
              const SizedBox(height: 14),

              // ===== PHONE =====
              _buildField(_phoneController, 'رقم الجوال', Iconsax.call, theme, keyboard: TextInputType.phone),
              const SizedBox(height: 14),

              // ===== PASSWORD =====
              Container(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)],
                ),
                child: TextField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    hintText: 'كلمة المرور',
                    hintStyle: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.4)),
                    border: InputBorder.none,
                    prefixIcon: Icon(Iconsax.lock, size: 20, color: theme.colorScheme.primary),
                    suffixIcon: IconButton(
                      icon: Icon(_obscurePassword ? Iconsax.eye_slash : Iconsax.eye, size: 20),
                      onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                  ),
                ),
              ),

              // ===== AGENT EXTRA FIELDS =====
              if (_selectedRole == 1) ...[
                const SizedBox(height: 14),
                _buildField(TextEditingController(), 'رقم الرخصة العقارية', Iconsax.document_text, theme),
                const SizedBox(height: 14),
                _buildField(TextEditingController(), 'اسم المكتب / الشركة', Iconsax.building, theme),
              ],

              const SizedBox(height: 20),

              // ===== TERMS =====
              Row(
                children: [
                  Checkbox(
                    value: _acceptTerms,
                    onChanged: (v) => setState(() => _acceptTerms = v ?? false),
                    activeColor: AppColors.primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                  ),
                  Flexible(
                    child: Text.rich(
                      TextSpan(
                        text: 'أوافق على ',
                        style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurface.withOpacity(0.6)),
                        children: [
                          TextSpan(text: 'الشروط والأحكام', style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.w600)),
                          const TextSpan(text: ' و '),
                          TextSpan(text: 'سياسة الخصوصية', style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ===== REGISTER BUTTON =====
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _acceptTerms ? () {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainScreen()));
                  } : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    disabledBackgroundColor: AppColors.primary.withOpacity(0.3),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  child: Text(
                    _selectedRole == 0 ? 'إنشاء حساب عميل' : 'إنشاء حساب وكيل',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // ===== LOGIN LINK =====
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('لديك حساب بالفعل؟', style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.6))),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('تسجيل الدخول', style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _roleTab(String label, IconData icon, int index, ThemeData theme) {
    final isActive = _selectedRole == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedRole = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            gradient: isActive ? AppColors.primaryGradient : null,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: isActive ? Colors.white : theme.colorScheme.onSurface.withOpacity(0.5)),
              const SizedBox(width: 6),
              Text(label, style: TextStyle(
                color: isActive ? Colors.white : theme.colorScheme.onSurface.withOpacity(0.5),
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                fontSize: 13,
              )),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(TextEditingController ctrl, String hint, IconData icon, ThemeData theme, {TextInputType? keyboard}) {
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)],
      ),
      child: TextField(
        controller: ctrl,
        keyboardType: keyboard,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.4)),
          border: InputBorder.none,
          prefixIcon: Icon(icon, size: 20, color: theme.colorScheme.primary),
          contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        ),
      ),
    );
  }
}
`;

// ===== projects_screen.dart =====
files[path.join('screens', 'projects', 'projects_screen.dart')] = `import 'package:flutter/material.dart';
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
              Text('المشاريع', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text('أحدث المشاريع العقارية قيد التنفيذ', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withOpacity(0.6))),
              const SizedBox(height: 24),

              _projectCard(theme, 'مشروع واحة النخيل', 'الرياض - حي النخيل', 75, '1,200,000 - 2,500,000 ريال', 'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=800'),
              _projectCard(theme, 'أبراج المملكة السكنية', 'جدة - الكورنيش', 45, '800,000 - 1,800,000 ريال', 'https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=800'),
              _projectCard(theme, 'مجمع الياسمين', 'الرياض - حي الياسمين', 90, '650,000 - 1,100,000 ريال', 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800'),
              _projectCard(theme, 'حي المروج الجديد', 'الدمام - حي المروج', 30, '500,000 - 900,000 ريال', 'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800'),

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
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            child: Stack(
              children: [
                Image.network(imageUrl, height: 160, width: double.infinity, fit: BoxFit.cover),
                Positioned(
                  top: 12, right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: progress >= 75 ? AppColors.success : (progress >= 40 ? AppColors.warning : AppColors.primary),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text('$progress% مكتمل', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleLarge),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Iconsax.location, size: 14, color: theme.colorScheme.onSurface.withOpacity(0.5)),
                    const SizedBox(width: 4),
                    Text(location, style: theme.textTheme.bodySmall),
                  ],
                ),
                const SizedBox(height: 12),
                // Progress bar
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
                    Text('نطاق الأسعار', style: theme.textTheme.bodySmall),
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
`;

// Write all files
for (const [rel, content] of Object.entries(files)) {
  const full = path.join(base, rel);
  fs.mkdirSync(path.dirname(full), { recursive: true });
  fs.writeFileSync(full, content, 'utf8');
  console.log('OK: ' + rel);
}
console.log('\\nAll files written successfully!');
