import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';
import '../../models/property_model.dart';
import '../../services/user_ads_service.dart';
import '../property_details/property_details_screen.dart';
import '../properties/add_property_screen.dart';

class MyAdsScreen extends StatefulWidget {
  const MyAdsScreen({super.key});

  @override
  State<MyAdsScreen> createState() => _MyAdsScreenState();
}

class _MyAdsScreenState extends State<MyAdsScreen> {
  final _adsService = UserAdsService();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ads = _adsService.userAds;

    return Scaffold(
      appBar: AppBar(
        title: const Text('\u0625\u0639\u0644\u0627\u0646\u0627\u062a\u0643', style: TextStyle(fontWeight: FontWeight.w700)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(left: 12),
            child: GestureDetector(
              onTap: () async {
                await Navigator.push(context, MaterialPageRoute(builder: (_) => const AddPropertyScreen()));
                setState(() {}); // refresh after adding
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.add, size: 18, color: Colors.white),
                    SizedBox(width: 4),
                    Text('\u0625\u0636\u0627\u0641\u0629', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      body: ads.isEmpty ? _buildEmptyState(theme) : _buildAdsList(theme, ads),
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
                color: theme.colorScheme.primary.withOpacity(0.06),
                shape: BoxShape.circle,
              ),
              child: Icon(Iconsax.building_4, size: 48, color: theme.colorScheme.primary.withOpacity(0.3)),
            ),
            const SizedBox(height: 20),
            Text(
              '\u0644\u0627 \u062a\u0648\u062c\u062f \u0625\u0639\u0644\u0627\u0646\u0627\u062a \u0628\u0639\u062f',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: theme.colorScheme.onSurface),
            ),
            const SizedBox(height: 8),
            Text(
              '\u0623\u0636\u0641 \u0625\u0639\u0644\u0627\u0646\u0643 \u0627\u0644\u0623\u0648\u0644 \u0648\u0627\u0628\u062f\u0623 \u0641\u064a \u0639\u0631\u0636 \u0639\u0642\u0627\u0631\u0627\u062a\u0643\n\u0644\u0644\u0645\u0647\u062a\u0645\u064a\u0646 \u0648\u0627\u0644\u0645\u0634\u062a\u0631\u064a\u0646',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: theme.colorScheme.onSurface.withOpacity(0.45), height: 1.6),
            ),
            const SizedBox(height: 28),
            GestureDetector(
              onTap: () async {
                await Navigator.push(context, MaterialPageRoute(builder: (_) => const AddPropertyScreen()));
                setState(() {});
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 4))],
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.add, color: Colors.white, size: 20),
                    SizedBox(width: 8),
                    Text('\u0623\u0636\u0641 \u0625\u0639\u0644\u0627\u0646\u0643 \u0627\u0644\u0623\u0648\u0644', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== ADS LIST =====
  Widget _buildAdsList(ThemeData theme, List<Property> ads) {
    final pending = ads.where((a) => a.adStatus == AdStatus.pending).length;
    final approved = ads.where((a) => a.adStatus == AdStatus.approved).length;
    final rejected = ads.where((a) => a.adStatus == AdStatus.rejected).length;

    return Column(
      children: [
        // Stats bar
        Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withOpacity(0.04),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: theme.colorScheme.primary.withOpacity(0.1)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _statItem(theme, '${ads.length}', '\u0625\u062c\u0645\u0627\u0644\u064a', Iconsax.building_4, theme.colorScheme.primary),
              Container(width: 1, height: 30, color: theme.colorScheme.onSurface.withOpacity(0.08)),
              _statItem(theme, '$pending', '\u0645\u0639\u0644\u0642', Iconsax.clock, Colors.orange),
              Container(width: 1, height: 30, color: theme.colorScheme.onSurface.withOpacity(0.08)),
              _statItem(theme, '$approved', '\u0645\u0639\u062a\u0645\u062f', Iconsax.tick_circle, const Color(0xFF10B981)),
              Container(width: 1, height: 30, color: theme.colorScheme.onSurface.withOpacity(0.08)),
              _statItem(theme, '$rejected', '\u0645\u0631\u0641\u0648\u0636', Iconsax.close_circle, const Color(0xFFEF4444)),
            ],
          ),
        ),
        // List
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: ads.length,
            itemBuilder: (context, index) => _buildAdCard(theme, ads[index], index),
          ),
        ),
      ],
    );
  }

  Widget _statItem(ThemeData theme, String value, String label, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: color)),
        Text(label, style: TextStyle(fontSize: 10, color: theme.colorScheme.onSurface.withOpacity(0.4))),
      ],
    );
  }

  // ===== STATUS BADGE =====
  Widget _statusBadge(Property ad) {
    Color bgColor;
    Color textColor;
    String label;
    IconData icon;

    switch (ad.adStatus) {
      case AdStatus.pending:
        bgColor = Colors.orange;
        textColor = Colors.white;
        label = '\u0642\u064a\u062f \u0627\u0644\u0645\u0631\u0627\u062c\u0639\u0629';
        icon = Iconsax.clock;
        break;
      case AdStatus.approved:
        bgColor = const Color(0xFF10B981);
        textColor = Colors.white;
        label = '\u0645\u0639\u062a\u0645\u062f';
        icon = Iconsax.tick_circle;
        break;
      case AdStatus.rejected:
        bgColor = const Color(0xFFEF4444);
        textColor = Colors.white;
        label = '\u0645\u0631\u0641\u0648\u0636';
        icon = Iconsax.close_circle;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: textColor),
          const SizedBox(width: 4),
          Text(label, style: TextStyle(color: textColor, fontSize: 10, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  // ===== AD CARD =====
  Widget _buildAdCard(ThemeData theme, Property ad, int index) {
    final isForSale = ad.listingType == '\u0644\u0644\u0628\u064a\u0639';
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => PropertyDetailsScreen(property: ad)));
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 2))],
          border: ad.adStatus == AdStatus.rejected
              ? Border.all(color: const Color(0xFFEF4444).withOpacity(0.3), width: 1)
              : null,
        ),
        child: Column(
          children: [
            // Image section
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: Stack(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 160,
                    child: ad.images.isNotEmpty
                        ? Image.network(
                            ad.images.first,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => _placeholderImage(theme),
                          )
                        : _placeholderImage(theme),
                  ),
                  // Status badge
                  Positioned(
                    top: 10, right: 10,
                    child: _statusBadge(ad),
                  ),
                  // Type badge
                  Positioned(
                    top: 10, left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: isForSale ? AppColors.badgeSale : AppColors.badgeRent,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(ad.listingType, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
                    ),
                  ),
                  // Delete button
                  Positioned(
                    bottom: 10, left: 10,
                    child: GestureDetector(
                      onTap: () => _confirmDelete(ad, index),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Iconsax.trash, size: 16, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Rejection reason
            if (ad.adStatus == AdStatus.rejected && ad.rejectionReason != null)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.fromLTRB(14, 10, 14, 0),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFEF4444).withOpacity(0.06),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFEF4444).withOpacity(0.15)),
                ),
                child: Row(
                  children: [
                    const Icon(Iconsax.info_circle, size: 16, color: Color(0xFFEF4444)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '\u0633\u0628\u0628 \u0627\u0644\u0631\u0641\u0636: ${ad.rejectionReason}',
                        style: const TextStyle(fontSize: 11, color: Color(0xFFEF4444), height: 1.3),
                      ),
                    ),
                  ],
                ),
              ),
            // Info section
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(ad.type, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: theme.colorScheme.primary)),
                      ),
                      const Spacer(),
                      Text(_formatPrice(ad.price), style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: theme.colorScheme.primary)),
                      Text(' \u0631\u064a\u0627\u0644', style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurface.withOpacity(0.4))),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(ad.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Iconsax.location, size: 14, color: theme.colorScheme.onSurface.withOpacity(0.4)),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          '${ad.neighborhood}\u060c ${ad.city}',
                          style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurface.withOpacity(0.5)),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // Specs row
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.onSurface.withOpacity(0.02),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _specItem(theme, Iconsax.ruler, '${ad.area.toInt()} \u0645\u00b2'),
                        _specItem(theme, Iconsax.lamp, '${ad.bedrooms} \u063a\u0631\u0641'),
                        _specItem(theme, Iconsax.drop, '${ad.bathrooms} \u062d\u0645\u0627\u0645'),
                        _specItem(theme, Iconsax.home_2, '${ad.livingRooms} \u0635\u0627\u0644\u0629'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Date
                  Row(
                    children: [
                      Icon(Iconsax.calendar, size: 13, color: theme.colorScheme.onSurface.withOpacity(0.3)),
                      const SizedBox(width: 4),
                      Text(
                        _formatDate(ad.createdAt),
                        style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurface.withOpacity(0.35)),
                      ),
                      const Spacer(),
                      Icon(Iconsax.eye, size: 13, color: theme.colorScheme.onSurface.withOpacity(0.3)),
                      const SizedBox(width: 4),
                      Text('0 \u0645\u0634\u0627\u0647\u062f\u0629', style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurface.withOpacity(0.35))),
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

  Widget _specItem(ThemeData theme, IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: theme.colorScheme.primary.withOpacity(0.6)),
        const SizedBox(width: 4),
        Text(text, style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurface.withOpacity(0.6), fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _placeholderImage(ThemeData theme) {
    return Container(
      color: theme.colorScheme.onSurface.withOpacity(0.04),
      child: Center(child: Icon(Iconsax.building_4, size: 48, color: theme.colorScheme.onSurface.withOpacity(0.15))),
    );
  }

  void _confirmDelete(Property ad, int index) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text('\u062d\u0630\u0641 \u0627\u0644\u0625\u0639\u0644\u0627\u0646', style: TextStyle(fontWeight: FontWeight.w700)),
        content: const Text('\u0647\u0644 \u0623\u0646\u062a \u0645\u062a\u0623\u0643\u062f \u0645\u0646 \u062d\u0630\u0641 \u0647\u0630\u0627 \u0627\u0644\u0625\u0639\u0644\u0627\u0646\u061f \u0644\u0627 \u064a\u0645\u0643\u0646 \u0627\u0644\u062a\u0631\u0627\u062c\u0639 \u0639\u0646 \u0647\u0630\u0627 \u0627\u0644\u0625\u062c\u0631\u0627\u0621.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('\u0625\u0644\u063a\u0627\u0621', style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5))),
          ),
          TextButton(
            onPressed: () {
              _adsService.removeAd(ad.id);
              setState(() {});
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('\u062a\u0645 \u062d\u0630\u0641 \u0627\u0644\u0625\u0639\u0644\u0627\u0646 \u0628\u0646\u062c\u0627\u062d')),
              );
            },
            child: const Text('\u062d\u0630\u0641', style: TextStyle(color: AppColors.error, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  String _formatPrice(double price) {
    if (price >= 1000000) return '${(price / 1000000).toStringAsFixed(price % 1000000 == 0 ? 0 : 1)} \u0645\u0644\u064a\u0648\u0646';
    if (price >= 1000) return '${(price / 1000).toStringAsFixed(price % 1000 == 0 ? 0 : 1)} \u0623\u0644\u0641';
    return price.toStringAsFixed(0);
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inMinutes < 1) return '\u0627\u0644\u0622\u0646';
    if (diff.inMinutes < 60) return '\u0645\u0646\u0630 ${diff.inMinutes} \u062f\u0642\u064a\u0642\u0629';
    if (diff.inHours < 24) return '\u0645\u0646\u0630 ${diff.inHours} \u0633\u0627\u0639\u0629';
    if (diff.inDays < 7) return '\u0645\u0646\u0630 ${diff.inDays} \u064a\u0648\u0645';
    return '${date.day}/${date.month}/${date.year}';
  }
}
