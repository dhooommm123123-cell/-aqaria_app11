import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';
import '../../models/property_model.dart';
import '../../services/favorites_service.dart';
import '../property_details/property_details_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final _favService = FavoritesService();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final favs = _favService.favorites;

    return Scaffold(
      appBar: AppBar(
        title: const Text('المفضلة', style: TextStyle(fontWeight: FontWeight.w700)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          if (favs.isNotEmpty)
            IconButton(
              onPressed: _confirmClearAll,
              icon: Icon(Iconsax.trash, size: 20, color: theme.colorScheme.error),
              tooltip: 'حذف الكل',
            ),
        ],
      ),
      body: favs.isEmpty ? _buildEmptyState(theme) : _buildFavList(theme, favs),
    );
  }

  // ===== EMPTY STATE =====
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
                color: Colors.red.withOpacity(0.06),
                shape: BoxShape.circle,
              ),
              child: Icon(Iconsax.heart, size: 48, color: Colors.red.withOpacity(0.3)),
            ),
            const SizedBox(height: 20),
            Text(
              'لا توجد عقارات في المفضلة',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: theme.colorScheme.onSurface),
            ),
            const SizedBox(height: 8),
            Text(
              'أضف العقارات التي تعجبك إلى المفضلة\nلتصل إليها بسهولة لاحقاً',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: theme.colorScheme.onSurface.withOpacity(0.45), height: 1.6),
            ),
          ],
        ),
      ),
    );
  }

  // ===== FAVORITES LIST =====
  Widget _buildFavList(ThemeData theme, List<Property> favs) {
    return Column(
      children: [
        // Count header
        Container(
          margin: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            children: [
              Icon(Iconsax.heart5, size: 18, color: Colors.red.withOpacity(0.7)),
              const SizedBox(width: 6),
              Text('${favs.length} عقار في المفضلة', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: theme.colorScheme.onSurface.withOpacity(0.5))),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: favs.length,
            itemBuilder: (context, index) => _buildFavCard(theme, favs[index]),
          ),
        ),
      ],
    );
  }

  // ===== FAV CARD =====
  Widget _buildFavCard(ThemeData theme, Property property) {
    final isForSale = property.listingType == 'للبيع';
    return Dismissible(
      key: Key(property.id),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(16),
        ),
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.only(left: 24),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Iconsax.trash, color: Colors.white, size: 24),
            SizedBox(height: 4),
            Text('حذف', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
      onDismissed: (_) {
        _favService.remove(property.id);
        setState(() {});
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('تم إزالة "${property.title}" من المفضلة'),
            action: SnackBarAction(
              label: 'تراجع',
              textColor: Colors.white,
              onPressed: () {
                _favService.toggle(property);
                setState(() {});
              },
            ),
          ),
        );
      },
      child: GestureDetector(
        onTap: () async {
          await Navigator.push(context, MaterialPageRoute(builder: (_) => PropertyDetailsScreen(property: property)));
          setState(() {}); // refresh in case unfavorited from details
        },
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 2))],
          ),
          child: Row(
            children: [
              // Image
              ClipRRect(
                borderRadius: const BorderRadius.horizontal(right: Radius.circular(16)),
                child: SizedBox(
                  width: 120,
                  height: 130,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      property.images.isNotEmpty
                          ? Image.network(property.images.first, fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => _placeholder(theme))
                          : _placeholder(theme),
                      // Type badge
                      Positioned(
                        top: 8, right: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                          decoration: BoxDecoration(
                            color: isForSale ? AppColors.badgeSale : AppColors.badgeRent,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Text(property.listingType, style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Info
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(property.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14), maxLines: 1, overflow: TextOverflow.ellipsis),
                          ),
                          GestureDetector(
                            onTap: () {
                              _favService.remove(property.id);
                              setState(() {});
                            },
                            child: const Icon(Iconsax.heart5, size: 20, color: Colors.red),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(Iconsax.location, size: 13, color: theme.colorScheme.onSurface.withOpacity(0.4)),
                          const SizedBox(width: 3),
                          Expanded(
                            child: Text(
                              '${property.neighborhood}، ${property.city}',
                              style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurface.withOpacity(0.5)),
                              maxLines: 1, overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // Specs
                      Row(
                        children: [
                          _miniSpec(theme, Iconsax.ruler, '${property.area.toInt()}م²'),
                          const SizedBox(width: 10),
                          _miniSpec(theme, Iconsax.lamp, '${property.bedrooms}'),
                          const SizedBox(width: 10),
                          _miniSpec(theme, Iconsax.drop, '${property.bathrooms}'),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // Price
                      Text(
                        '${_formatPrice(property.price)} ريال',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: theme.colorScheme.primary),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _miniSpec(ThemeData theme, IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 13, color: theme.colorScheme.primary.withOpacity(0.5)),
        const SizedBox(width: 3),
        Text(text, style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurface.withOpacity(0.5), fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _placeholder(ThemeData theme) {
    return Container(
      color: theme.colorScheme.onSurface.withOpacity(0.04),
      child: Center(child: Icon(Iconsax.building_4, size: 30, color: theme.colorScheme.onSurface.withOpacity(0.15))),
    );
  }

  void _confirmClearAll() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text('حذف جميع المفضلة', style: TextStyle(fontWeight: FontWeight.w700)),
        content: const Text('هل أنت متأكد من حذف جميع العقارات من المفضلة؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('إلغاء', style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5))),
          ),
          TextButton(
            onPressed: () {
              final allFavs = List<Property>.from(_favService.favorites);
              for (final p in allFavs) {
                _favService.remove(p.id);
              }
              setState(() {});
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم حذف جميع المفضلة')),
              );
            },
            child: const Text('حذف الكل', style: TextStyle(color: AppColors.error, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  String _formatPrice(double price) {
    if (price >= 1000000) return '${(price / 1000000).toStringAsFixed(price % 1000000 == 0 ? 0 : 1)} مليون';
    if (price >= 1000) return '${(price / 1000).toStringAsFixed(price % 1000 == 0 ? 0 : 1)} ألف';
    return price.toStringAsFixed(0);
  }
}
