import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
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

  Property get p => widget.property;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: Stack(
        children: [
          // ===== SCROLLABLE CONTENT =====
          CustomScrollView(
            slivers: [
              // ===== IMAGE GALLERY =====
              SliverToBoxAdapter(child: _buildImageGallery(theme)),
              // ===== DETAILS =====
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title & Price
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: p.listingType == 'للبيع'
                                            ? AppColors.badgeSale.withOpacity(0.1)
                                            : AppColors.badgeRent.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        p.listingType,
                                        style: TextStyle(
                                          color: p.listingType == 'للبيع' ? AppColors.badgeSale : AppColors.badgeRent,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    if (p.isFeatured) ...[
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: AppColors.badgeFeatured.withOpacity(0.15),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: const Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(Iconsax.star5, size: 12, color: AppColors.badgeFeatured),
                                            SizedBox(width: 3),
                                            Text('مميز', style: TextStyle(color: Color(0xFFB8860B), fontSize: 11, fontWeight: FontWeight.w700)),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Text(p.title, style: theme.textTheme.headlineSmall),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // Location
                      Row(
                        children: [
                          Icon(Iconsax.location, size: 16, color: theme.colorScheme.onSurface.withOpacity(0.5)),
                          const SizedBox(width: 4),
                          Text(p.location, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withOpacity(0.6))),
                        ],
                      ),
                      const SizedBox(height: 14),
                      // Price
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(p.priceLabel, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                      ),

                      const SizedBox(height: 24),

                      // ===== SPECS =====
                      Text('المواصفات', style: theme.textTheme.titleLarge),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _specCard(theme, Iconsax.ruler, '${p.area.toInt()} م²', 'المساحة'),
                          const SizedBox(width: 10),
                          _specCard(theme, Icons.king_bed_outlined, '${p.bedrooms}', 'غرف النوم'),
                          const SizedBox(width: 10),
                          _specCard(theme, Icons.bathtub_outlined, '${p.bathrooms}', 'دورات المياه'),
                          const SizedBox(width: 10),
                          _specCard(theme, Iconsax.house, '${p.livingRooms}', 'صالات'),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // ===== DESCRIPTION =====
                      Text('الوصف', style: theme.textTheme.titleLarge),
                      const SizedBox(height: 10),
                      Text(p.description, style: theme.textTheme.bodyMedium?.copyWith(height: 1.8, color: theme.colorScheme.onSurface.withOpacity(0.7))),

                      // ===== EXTRA INFO (Furnishing, Direction, Floor, Age) =====
                      if (p.extras != null && (p.extras!['furnishing'] != null || p.extras!['direction'] != null || p.extras!['floor'] != null || p.extras!['age'] != null)) ...[
                        const SizedBox(height: 24),
                        Text('معلومات إضافية', style: theme.textTheme.titleLarge),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surface,
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)],
                          ),
                          child: Column(
                            children: [
                              if (p.extras!['furnishing'] != null && (p.extras!['furnishing'] as String).isNotEmpty)
                                _infoRow(theme, Iconsax.home_2, 'التأثيث', p.extras!['furnishing']),
                              if (p.extras!['direction'] != null && (p.extras!['direction'] as String).isNotEmpty)
                                _infoRow(theme, Iconsax.routing_2, 'الواجهة', p.extras!['direction']),
                              if (p.extras!['floor'] != null && (p.extras!['floor'] as String).isNotEmpty)
                                _infoRow(theme, Iconsax.building_4, 'الطابق', p.extras!['floor']),
                              if (p.extras!['age'] != null && (p.extras!['age'] as String).isNotEmpty)
                                _infoRow(theme, Iconsax.calendar, 'عمر العقار', '${p.extras!['age']} سنة'),
                              if (p.extras!['kitchens'] != null && (p.extras!['kitchens'] as int) > 0)
                                _infoRow(theme, Iconsax.coffee, 'المطابخ', '${p.extras!['kitchens']}'),
                            ],
                          ),
                        ),
                      ],

                      // ===== AMENITIES =====
                      if (p.extras != null && p.extras!['amenities'] != null && (p.extras!['amenities'] as List).isNotEmpty) ...[
                        const SizedBox(height: 24),
                        Text('مميزات العقار', style: theme.textTheme.titleLarge),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: (p.extras!['amenities'] as List).map<Widget>((amenity) {
                            return Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: AppColors.primary.withOpacity(0.15)),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Iconsax.tick_circle5, size: 16, color: AppColors.primary),
                                  const SizedBox(width: 6),
                                  Text(amenity.toString(), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.primary)),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ],

                      // ===== NEARBY SERVICES =====
                      if (p.extras != null && p.extras!['nearbyServices'] != null && (p.extras!['nearbyServices'] as List).isNotEmpty) ...[
                        const SizedBox(height: 24),
                        Text('الخدمات القريبة', style: theme.textTheme.titleLarge),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: (p.extras!['nearbyServices'] as List).map<Widget>((service) {
                            return Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: AppColors.success.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: AppColors.success.withOpacity(0.15)),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Iconsax.location5, size: 16, color: AppColors.success),
                                  const SizedBox(width: 6),
                                  Text(service.toString(), style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.success)),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ],

                      // ===== MAP LOCATION =====
                      const SizedBox(height: 24),
                      Text('الموقع على الخريطة', style: theme.textTheme.titleLarge),
                      const SizedBox(height: 12),
                      Container(
                        height: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 10)],
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Stack(
                          children: [
                            FlutterMap(
                              options: MapOptions(
                                initialCenter: LatLng(p.latitude, p.longitude),
                                initialZoom: 15,
                                interactionOptions: const InteractionOptions(
                                  flags: InteractiveFlag.none,
                                ),
                              ),
                              children: [
                                TileLayer(
                                  urlTemplate: 'https://{s}.tile.openstreetmap.fr/hot/{z}/{x}/{y}.png',
                                  subdomains: const ['a', 'b', 'c'],
                                  userAgentPackageName: 'com.aqari.app',
                                ),
                                CircleLayer(
                                  circles: [
                                    CircleMarker(
                                      point: LatLng(p.latitude, p.longitude),
                                      radius: 50,
                                      color: AppColors.primary.withOpacity(0.1),
                                      borderColor: AppColors.primary.withOpacity(0.3),
                                      borderStrokeWidth: 2,
                                    ),
                                  ],
                                ),
                                MarkerLayer(
                                  markers: [
                                    Marker(
                                      point: LatLng(p.latitude, p.longitude),
                                      width: 40,
                                      height: 40,
                                      child: Icon(Iconsax.location5, size: 36, color: AppColors.primary,
                                        shadows: [Shadow(color: Colors.black.withOpacity(0.3), blurRadius: 6, offset: const Offset(0, 3))],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            // Location label overlay
                            Positioned(
                              bottom: 8, right: 8, left: 8,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.92),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Iconsax.location, size: 16, color: AppColors.primary),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        p.location,
                                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // ===== AGENT INFO =====
                      Text('المعلن', style: theme.textTheme.titleLarge),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10)],
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 25,
                              backgroundImage: p.agentAvatar.isNotEmpty ? CachedNetworkImageProvider(p.agentAvatar) : null,
                              child: p.agentAvatar.isEmpty ? const Icon(Iconsax.profile_circle) : null,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(p.agentName, style: theme.textTheme.titleMedium),
                                      if (p.isVerified) ...[
                                        const SizedBox(width: 6),
                                        const Icon(Icons.verified, size: 16, color: AppColors.primary),
                                      ],
                                    ],
                                  ),
                                  Text('وكيل عقاري', style: theme.textTheme.bodySmall),
                                ],
                              ),
                            ),
                            // Call
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: AppColors.success.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(Iconsax.call, color: AppColors.success, size: 20),
                            ),
                            const SizedBox(width: 8),
                            // WhatsApp
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: const Color(0xFF25D366).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(Icons.chat, color: Color(0xFF25D366), size: 20),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 120),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // ===== TOP BAR =====
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _circleButton(Iconsax.arrow_right_3, () => Navigator.pop(context)),
                    Row(
                      children: [
                        _circleButton(Iconsax.share, () {}),
                        const SizedBox(width: 8),
                        _circleButton(
                          _isFavorite ? Iconsax.heart5 : Iconsax.heart,
                          () => setState(() => _isFavorite = !_isFavorite),
                          iconColor: _isFavorite ? AppColors.error : null,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ===== BOTTOM ACTION BAR =====
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 30),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 20, offset: const Offset(0, -5))],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Iconsax.call),
                      label: const Text('اتصال'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.chat_outlined),
                      label: const Text('واتساب'),
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF25D366)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageGallery(ThemeData theme) {
    return SizedBox(
      height: 320,
      child: Stack(
        children: [
          PageView.builder(
            itemCount: p.images.length,
            onPageChanged: (i) => setState(() => _currentImage = i),
            itemBuilder: (context, index) {
              return CachedNetworkImage(
                imageUrl: p.images[index],
                fit: BoxFit.cover,
                width: double.infinity,
              );
            },
          ),
          // Image counter
          Positioned(
            bottom: 16,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(p.images.length, (index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: _currentImage == index ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentImage == index ? AppColors.primary : Colors.white.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _specCard(ThemeData theme, IconData icon, String value, String label) {
    return Expanded(
      child: Container(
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
            Text(value, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
            const SizedBox(height: 2),
            Text(label, style: TextStyle(fontSize: 10, color: theme.colorScheme.onSurface.withOpacity(0.5))),
          ],
        ),
      ),
    );
  }

  Widget _circleButton(IconData icon, VoidCallback onTap, {Color? iconColor}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.35),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: iconColor ?? Colors.white, size: 20),
      ),
    );
  }

  Widget _infoRow(ThemeData theme, IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withOpacity(0.08),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: theme.colorScheme.primary),
          ),
          const SizedBox(width: 12),
          Text(label, style: TextStyle(fontSize: 13, color: theme.colorScheme.onSurface.withOpacity(0.55))),
          const Spacer(),
          Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

