import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';
import '../../models/property_model.dart';
import '../../services/user_ads_service.dart';
import '../property_details/property_details_screen.dart';

class AdsManagementScreen extends StatefulWidget {
  const AdsManagementScreen({super.key});

  @override
  State<AdsManagementScreen> createState() => _AdsManagementScreenState();
}

class _AdsManagementScreenState extends State<AdsManagementScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _adsService = UserAdsService();
  final _rejectionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _rejectionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final all = _adsService.userAds;
    final pending = _adsService.pendingAds;
    final approved = _adsService.approvedAds;
    final rejected = _adsService.rejectedAds;

    return Scaffold(
      body: Column(
        children: [
          // HEADER
          Container(
            color: theme.scaffoldBackgroundColor.withOpacity(0.75),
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
                    Text('\u0625\u062f\u0627\u0631\u0629 \u0627\u0644\u0625\u0639\u0644\u0627\u0646\u0627\u062a', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                    const Spacer(),
                    if (pending.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(color: Colors.orange.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Iconsax.clock, size: 14, color: Colors.orange),
                            const SizedBox(width: 4),
                            Text('${pending.length} \u0628\u0627\u0646\u062a\u0638\u0627\u0631\u0643', style: const TextStyle(color: Colors.orange, fontSize: 11, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 14),
                // Stats row
                Row(
                  children: [
                    _miniStat(theme, '\u0645\u0639\u0644\u0642', pending.length.toString(), Colors.orange),
                    const SizedBox(width: 8),
                    _miniStat(theme, '\u0645\u0639\u062a\u0645\u062f', approved.length.toString(), const Color(0xFF10B981)),
                    const SizedBox(width: 8),
                    _miniStat(theme, '\u0645\u0631\u0641\u0648\u0636', rejected.length.toString(), const Color(0xFFEF4444)),
                  ],
                ),
                const SizedBox(height: 10),
                TabBar(
                  controller: _tabController,
                  labelColor: AppColors.primary,
                  unselectedLabelColor: theme.colorScheme.onSurface.withOpacity(0.45),
                  indicatorColor: AppColors.primary,
                  indicatorSize: TabBarIndicatorSize.label,
                  labelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  tabs: [
                    Tab(text: '\u0627\u0644\u0643\u0644 (${all.length})'),
                    Tab(text: '\u0645\u0639\u0644\u0642 (${pending.length})'),
                    Tab(text: '\u0645\u0639\u062a\u0645\u062f (${approved.length})'),
                    Tab(text: '\u0645\u0631\u0641\u0648\u0636 (${rejected.length})'),
                  ],
                ),
              ],
            ),
          ),

          // LIST
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildAdList(theme, all),
                _buildAdList(theme, pending),
                _buildAdList(theme, approved),
                _buildAdList(theme, rejected),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _miniStat(ThemeData theme, String label, String count, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(color: color.withOpacity(0.08), borderRadius: BorderRadius.circular(12), border: Border.all(color: color.withOpacity(0.15))),
        child: Column(
          children: [
            Text(count, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: color)),
            const SizedBox(height: 2),
            Text(label, style: TextStyle(fontSize: 10, color: color, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  Widget _buildAdList(ThemeData theme, List<Property> ads) {
    if (ads.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Iconsax.building_4, size: 56, color: theme.colorScheme.onSurface.withOpacity(0.15)),
            const SizedBox(height: 12),
            Text('\u0644\u0627 \u062a\u0648\u062c\u062f \u0625\u0639\u0644\u0627\u0646\u0627\u062a', style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.4), fontSize: 15)),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      itemCount: ads.length,
      itemBuilder: (context, i) => _buildAdCard(theme, ads[i]),
    );
  }

  Widget _buildAdCard(ThemeData theme, Property ad) {
    Color statusColor;
    String statusLabel;
    IconData statusIcon;

    switch (ad.adStatus) {
      case AdStatus.pending:
        statusColor = Colors.orange;
        statusLabel = '\u0642\u064a\u062f \u0627\u0644\u0645\u0631\u0627\u062c\u0639\u0629';
        statusIcon = Iconsax.clock;
        break;
      case AdStatus.approved:
        statusColor = const Color(0xFF10B981);
        statusLabel = '\u0645\u0639\u062a\u0645\u062f';
        statusIcon = Iconsax.tick_circle;
        break;
      case AdStatus.rejected:
        statusColor = const Color(0xFFEF4444);
        statusLabel = '\u0645\u0631\u0641\u0648\u0636';
        statusIcon = Iconsax.close_circle;
        break;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 3))],
        border: Border(right: BorderSide(color: statusColor, width: 3)),
      ),
      child: Column(
        children: [
          // Image + Info Row
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: SizedBox(
                    width: 90, height: 90,
                    child: ad.images.isNotEmpty
                        ? Image.network(ad.images.first, fit: BoxFit.cover, errorBuilder: (_, __, ___) => _placeholder(theme))
                        : _placeholder(theme),
                  ),
                ),
                const SizedBox(width: 12),
                // Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Status badge + type
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(color: statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(statusIcon, size: 11, color: statusColor),
                                const SizedBox(width: 3),
                                Text(statusLabel, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: statusColor)),
                              ],
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(color: theme.colorScheme.primary.withOpacity(0.08), borderRadius: BorderRadius.circular(5)),
                            child: Text(ad.type, style: TextStyle(fontSize: 9, fontWeight: FontWeight.w600, color: theme.colorScheme.primary)),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: (ad.listingType == '\u0644\u0644\u0628\u064a\u0639' ? AppColors.badgeSale : AppColors.badgeRent).withOpacity(0.15),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Text(ad.listingType, style: TextStyle(fontSize: 9, fontWeight: FontWeight.w600, color: ad.listingType == '\u0644\u0644\u0628\u064a\u0639' ? AppColors.badgeSale : AppColors.badgeRent)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(ad.title, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700), maxLines: 1, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Iconsax.location, size: 12, color: theme.colorScheme.onSurface.withOpacity(0.4)),
                          const SizedBox(width: 3),
                          Expanded(child: Text('${ad.neighborhood}\u060c ${ad.city}', style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurface.withOpacity(0.45)), maxLines: 1, overflow: TextOverflow.ellipsis)),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(_formatPrice(ad.price), style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: theme.colorScheme.primary)),
                          Text(' \u0631.\u0633', style: TextStyle(fontSize: 10, color: theme.colorScheme.onSurface.withOpacity(0.4))),
                          const Spacer(),
                          Icon(Iconsax.user, size: 12, color: theme.colorScheme.onSurface.withOpacity(0.35)),
                          const SizedBox(width: 3),
                          Text(ad.agentName, style: TextStyle(fontSize: 10, color: theme.colorScheme.onSurface.withOpacity(0.4))),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Rejection reason (if rejected)
          if (ad.adStatus == AdStatus.rejected && ad.rejectionReason != null)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(12, 0, 12, 8),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFEF4444).withOpacity(0.05),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Iconsax.info_circle, size: 14, color: Color(0xFFEF4444)),
                  const SizedBox(width: 6),
                  Expanded(child: Text('\u0633\u0628\u0628 \u0627\u0644\u0631\u0641\u0636: ${ad.rejectionReason}', style: const TextStyle(fontSize: 10, color: Color(0xFFEF4444)))),
                ],
              ),
            ),

          // Action buttons
          Container(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: Row(
              children: [
                // View details
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => PropertyDetailsScreen(property: ad)));
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 9),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.onSurface.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Iconsax.eye, size: 15, color: theme.colorScheme.onSurface.withOpacity(0.5)),
                          const SizedBox(width: 5),
                          Text('\u0639\u0631\u0636', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: theme.colorScheme.onSurface.withOpacity(0.6))),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),

                // Approve button
                if (ad.adStatus != AdStatus.approved)
                  Expanded(
                    child: GestureDetector(
                      onTap: () => _approveAd(ad),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        decoration: BoxDecoration(
                          color: const Color(0xFF10B981),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Iconsax.tick_circle, size: 15, color: Colors.white),
                            SizedBox(width: 5),
                            Text('\u0645\u0648\u0627\u0641\u0642\u0629', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white)),
                          ],
                        ),
                      ),
                    ),
                  ),

                if (ad.adStatus != AdStatus.approved)
                  const SizedBox(width: 8),

                // Reject button
                if (ad.adStatus != AdStatus.rejected)
                  Expanded(
                    child: GestureDetector(
                      onTap: () => _showRejectDialog(ad),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEF4444).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFFEF4444).withOpacity(0.3)),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Iconsax.close_circle, size: 15, color: Color(0xFFEF4444)),
                            SizedBox(width: 5),
                            Text('\u0631\u0641\u0636', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFFEF4444))),
                          ],
                        ),
                      ),
                    ),
                  ),

                // If already approved, show revoke option
                if (ad.adStatus == AdStatus.approved) ...[
                  const SizedBox(width: 8),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => _showRejectDialog(ad),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEF4444).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFFEF4444).withOpacity(0.3)),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Iconsax.slash, size: 15, color: Color(0xFFEF4444)),
                            SizedBox(width: 5),
                            Text('\u0625\u0644\u063a\u0627\u0621', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFFEF4444))),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _placeholder(ThemeData theme) {
    return Container(
      color: theme.colorScheme.onSurface.withOpacity(0.04),
      child: Center(child: Icon(Iconsax.building_4, size: 32, color: theme.colorScheme.onSurface.withOpacity(0.15))),
    );
  }

  void _approveAd(Property ad) {
    setState(() {
      _adsService.approveAd(ad.id);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('\u062a\u0645 \u0627\u0639\u062a\u0645\u0627\u062f \u0625\u0639\u0644\u0627\u0646 "${ad.title}" \u2705'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: const Color(0xFF10B981),
      ),
    );
  }

  void _showRejectDialog(Property ad) {
    _rejectionController.clear();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text('\u0631\u0641\u0636 \u0627\u0644\u0625\u0639\u0644\u0627\u0646', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('\u0625\u0639\u0644\u0627\u0646: ${ad.title}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
            const SizedBox(height: 12),
            const Text('\u0633\u0628\u0628 \u0627\u0644\u0631\u0641\u0636:', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextField(
              controller: _rejectionController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: '\u0627\u0643\u062a\u0628 \u0633\u0628\u0628 \u0627\u0644\u0631\u0641\u0636 \u0644\u064a\u0638\u0647\u0631 \u0644\u0644\u0639\u0645\u064a\u0644...',
                hintStyle: const TextStyle(fontSize: 12),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                contentPadding: const EdgeInsets.all(12),
              ),
            ),
            const SizedBox(height: 8),
            // Quick reasons
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                _quickReason('\u0645\u0639\u0644\u0648\u0645\u0627\u062a \u063a\u064a\u0631 \u0635\u062d\u064a\u062d\u0629'),
                _quickReason('\u0635\u0648\u0631 \u063a\u064a\u0631 \u0645\u0646\u0627\u0633\u0628\u0629'),
                _quickReason('\u0633\u0639\u0631 \u063a\u064a\u0631 \u0645\u0646\u0637\u0642\u064a'),
                _quickReason('\u0625\u0639\u0644\u0627\u0646 \u0645\u0643\u0631\u0631'),
                _quickReason('\u0645\u062e\u0627\u0644\u0641 \u0644\u0644\u0634\u0631\u0648\u0637'),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('\u0625\u0644\u063a\u0627\u0621'),
          ),
          TextButton(
            onPressed: () {
              final reason = _rejectionController.text.isNotEmpty
                  ? _rejectionController.text
                  : '\u0645\u062e\u0627\u0644\u0641 \u0644\u0633\u064a\u0627\u0633\u0629 \u0627\u0644\u0627\u0633\u062a\u062e\u062f\u0627\u0645';
              setState(() {
                _adsService.rejectAd(ad.id, reason: reason);
              });
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('\u062a\u0645 \u0631\u0641\u0636 \u0625\u0639\u0644\u0627\u0646 "${ad.title}" \u274c'),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  backgroundColor: const Color(0xFFEF4444),
                ),
              );
            },
            child: const Text('\u0631\u0641\u0636', style: TextStyle(color: Color(0xFFEF4444), fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  Widget _quickReason(String text) {
    return GestureDetector(
      onTap: () {
        _rejectionController.text = text;
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFFEF4444).withOpacity(0.06),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFEF4444).withOpacity(0.15)),
        ),
        child: Text(text, style: const TextStyle(fontSize: 10, color: Color(0xFFEF4444))),
      ),
    );
  }

  String _formatPrice(double price) {
    if (price >= 1000000) return '${(price / 1000000).toStringAsFixed(price % 1000000 == 0 ? 0 : 1)} \u0645\u0644\u064a\u0648\u0646';
    if (price >= 1000) return '${(price / 1000).toStringAsFixed(price % 1000 == 0 ? 0 : 1)} \u0623\u0644\u0641';
    return price.toStringAsFixed(0);
  }
}
