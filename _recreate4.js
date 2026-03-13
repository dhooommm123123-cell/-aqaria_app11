const fs = require('fs');
const path = require('path');
const base = 'C:\\Users\\prns-\\Desktop\\aqari_app\\lib';

// property_details_screen.dart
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
  int _currentImage = 0;
  bool _isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final p = widget.property;
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            leading: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18),
              ),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(10)),
                  child: Icon(_isFavorite ? Icons.favorite : Icons.favorite_border, color: _isFavorite ? Colors.red : Colors.white, size: 18),
                ),
                onPressed: () => setState(() => _isFavorite = !_isFavorite),
              ),
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(10)),
                  child: const Icon(Icons.share, color: Colors.white, size: 18),
                ),
                onPressed: () {},
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  PageView.builder(
                    itemCount: p.images.length,
                    onPageChanged: (i) => setState(() => _currentImage = i),
                    itemBuilder: (_, i) => CachedNetworkImage(imageUrl: p.images[i], fit: BoxFit.cover, width: double.infinity),
                  ),
                  Positioned(
                    bottom: 16, left: 0, right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(p.images.length, (i) => Container(
                        width: _currentImage == i ? 24 : 8, height: 8,
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        decoration: BoxDecoration(
                          color: _currentImage == i ? Colors.white : Colors.white54,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      )),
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
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: p.listingType == '\u0644\u0644\u0628\u064A\u0639' ? AppColors.badgeSale : AppColors.badgeRent,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(p.listingType, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                      ),
                      const SizedBox(width: 8),
                      if (p.isVerified) const Icon(Icons.verified, size: 18, color: AppColors.primary),
                      const Spacer(),
                      Text(p.priceLabel, style: TextStyle(color: theme.colorScheme.primary, fontSize: 20, fontWeight: FontWeight.w800)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(p.title, style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Iconsax.location, size: 16, color: theme.colorScheme.onSurface.withOpacity(0.5)),
                      const SizedBox(width: 4),
                      Text(p.location, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withOpacity(0.6))),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text('\u0627\u0644\u0645\u0648\u0627\u0635\u0641\u0627\u062A', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(child: _specCard(theme, Iconsax.ruler, '\u0024{p.area.toInt()} \u0645\u00B2', '\u0627\u0644\u0645\u0633\u0627\u062D\u0629')),
                      const SizedBox(width: 10),
                      Expanded(child: _specCard(theme, Icons.king_bed_outlined, '\u0024{p.bedrooms}', '\u063A\u0631\u0641 \u0627\u0644\u0646\u0648\u0645')),
                      const SizedBox(width: 10),
                      Expanded(child: _specCard(theme, Icons.bathtub_outlined, '\u0024{p.bathrooms}', '\u062F\u0648\u0631\u0627\u062A \u0627\u0644\u0645\u064A\u0627\u0647')),
                      const SizedBox(width: 10),
                      Expanded(child: _specCard(theme, Iconsax.house, '\u0024{p.livingRooms}', '\u0635\u0627\u0644\u0627\u062A')),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text('\u0627\u0644\u0648\u0635\u0641', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(p.description, style: theme.textTheme.bodyMedium?.copyWith(height: 1.6, color: theme.colorScheme.onSurface.withOpacity(0.7))),
                  const SizedBox(height: 20),
                  Text('\u0627\u0644\u0645\u0639\u0644\u0646', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10)],
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(radius: 24, backgroundImage: NetworkImage(p.agentAvatar)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(p.agentName, style: theme.textTheme.titleMedium),
                              const SizedBox(height: 2),
                              Text('\u0648\u0643\u064A\u0644 \u0639\u0642\u0627\u0631\u064A', style: theme.textTheme.bodySmall),
                            ],
                          ),
                        ),
                        Container(
                          width: 40, height: 40,
                          decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                          child: const Icon(Iconsax.call, color: AppColors.primary, size: 20),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 40, height: 40,
                          decoration: BoxDecoration(color: const Color(0xFF25D366).withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                          child: const Icon(Iconsax.message, color: Color(0xFF25D366), size: 20),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.scaffoldBackgroundColor,
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))],
        ),
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Iconsax.call, size: 18),
                label: const Text('\u0627\u062A\u0635\u0627\u0644'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Iconsax.message, size: 18),
                label: const Text('\u0648\u0627\u062A\u0633\u0627\u0628'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF25D366),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _specCard(ThemeData theme, IconData icon, String value, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)],
      ),
      child: Column(
        children: [
          Icon(icon, size: 22, color: theme.colorScheme.primary),
          const SizedBox(height: 6),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
          const SizedBox(height: 2),
          Text(label, style: TextStyle(fontSize: 10, color: theme.colorScheme.onSurface.withOpacity(0.5))),
        ],
      ),
    );
  }
}
`, 'utf8');
console.log('CREATED: property_details_screen.dart');
