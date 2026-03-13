import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<_AppNotification> _notifications = [
    // ===== TODAY =====
    _AppNotification(
      type: _NType.discount,
      title: '\u062e\u0635\u0645 30% \u0639\u0644\u0649 \u0627\u0644\u062a\u0635\u0648\u064a\u0631 \u0627\u0644\u0627\u062d\u062a\u0631\u0627\u0641\u064a \ud83c\udf89',
      body: '\u0627\u0633\u062a\u0641\u062f \u0645\u0646 \u0639\u0631\u0636\u0646\u0627 \u0627\u0644\u062d\u0635\u0631\u064a \u0639\u0644\u0649 \u062e\u062f\u0645\u0629 \u0627\u0644\u062a\u0635\u0648\u064a\u0631 \u0627\u0644\u0627\u062d\u062a\u0631\u0627\u0641\u064a \u0644\u0639\u0642\u0627\u0631\u0643. \u0627\u0644\u0639\u0631\u0636 \u0633\u0627\u0631\u064a \u0644\u0646\u0647\u0627\u064a\u0629 \u0627\u0644\u0623\u0633\u0628\u0648\u0639!',
      time: '\u0645\u0646\u0630 5 \u062f\u0642\u0627\u0626\u0642',
      isRead: false,
      day: '\u0627\u0644\u064a\u0648\u0645',
    ),
    _AppNotification(
      type: _NType.offer,
      title: '\u0639\u0631\u0636 \u062e\u0627\u0635: \u0641\u064a\u0644\u0627 \u0641\u064a \u062d\u064a \u0627\u0644\u0646\u062e\u064a\u0644',
      body: '\u0641\u064a\u0644\u0627 \u0641\u0627\u062e\u0631\u0629 450\u0645\u00b2 \u0628\u0633\u0639\u0631 \u0645\u0645\u064a\u0632 2,100,000 \u0631\u064a\u0627\u0644 \u0628\u062f\u0644\u0627\u064b \u0645\u0646 2,500,000 \u0631\u064a\u0627\u0644. \u0641\u0631\u0635\u0629 \u0644\u0627 \u062a\u0639\u0648\u0636!',
      time: '\u0645\u0646\u0630 30 \u062f\u0642\u064a\u0642\u0629',
      isRead: false,
      day: '\u0627\u0644\u064a\u0648\u0645',
    ),
    _AppNotification(
      type: _NType.alert,
      title: '\u062a\u0645 \u0625\u0636\u0627\u0641\u0629 \u0639\u0642\u0627\u0631\u0627\u062a \u062c\u062f\u064a\u062f\u0629 \u0641\u064a \u0645\u0646\u0637\u0642\u062a\u0643',
      body: '5 \u0639\u0642\u0627\u0631\u0627\u062a \u062c\u062f\u064a\u062f\u0629 \u062a\u0645 \u0625\u0636\u0627\u0641\u062a\u0647\u0627 \u0641\u064a \u062d\u064a \u0627\u0644\u0645\u0644\u0642\u0627 \u0648\u062d\u064a \u0627\u0644\u0646\u062e\u064a\u0644. \u0627\u0637\u0644\u0639 \u0639\u0644\u064a\u0647\u0627 \u0627\u0644\u0622\u0646!',
      time: '\u0645\u0646\u0630 \u0633\u0627\u0639\u062a\u064a\u0646',
      isRead: false,
      day: '\u0627\u0644\u064a\u0648\u0645',
    ),

    // ===== YESTERDAY =====
    _AppNotification(
      type: _NType.discount,
      title: '\u0628\u0627\u0642\u0629 \u0627\u0644\u0625\u0639\u0644\u0627\u0646 \u0627\u0644\u0645\u0645\u064a\u0632 \u0628\u062e\u0635\u0645 50% \ud83d\udd25',
      body: '\u0627\u0634\u062a\u0631\u0643 \u0627\u0644\u0622\u0646 \u0641\u064a \u0628\u0627\u0642\u0629 \u0627\u0644\u0625\u0639\u0644\u0627\u0646 \u0627\u0644\u0645\u0645\u064a\u0632 \u0648\u0627\u062d\u0635\u0644 \u0639\u0644\u0649 \u0638\u0647\u0648\u0631 \u0623\u0643\u0628\u0631 \u0644\u0639\u0642\u0627\u0631\u0643 \u0628\u0646\u0635\u0641 \u0627\u0644\u0633\u0639\u0631!',
      time: '\u0623\u0645\u0633 10:30 \u0635',
      isRead: true,
      day: '\u0623\u0645\u0633',
    ),
    _AppNotification(
      type: _NType.alert,
      title: '\u062a\u062d\u062f\u064a\u062b \u0627\u0644\u062a\u0637\u0628\u064a\u0642',
      body: '\u062a\u0645 \u062a\u062d\u062f\u064a\u062b \u062a\u0637\u0628\u064a\u0642 \u0639\u0642\u0627\u0631\u064a \u0625\u0644\u0649 \u0627\u0644\u0625\u0635\u062f\u0627\u0631 \u0627\u0644\u062c\u062f\u064a\u062f \u0645\u0639 \u062a\u062d\u0633\u064a\u0646\u0627\u062a \u0641\u064a \u0627\u0644\u0628\u062d\u062b \u0648\u0627\u0644\u062e\u0631\u0627\u0626\u0637.',
      time: '\u0623\u0645\u0633 8:15 \u0635',
      isRead: true,
      day: '\u0623\u0645\u0633',
    ),
    _AppNotification(
      type: _NType.offer,
      title: '\u0639\u0642\u0627\u0631 \u0645\u0645\u064a\u0632 \u0642\u062f \u064a\u0639\u062c\u0628\u0643',
      body: '\u0634\u0642\u0629 3 \u063a\u0631\u0641 \u0641\u064a \u0637\u0631\u064a\u0642 \u0627\u0644\u0645\u0644\u0643 \u0641\u0647\u062f \u0628\u0633\u0639\u0631 \u0645\u0646\u0627\u0641\u0633. \u0645\u0637\u0627\u0628\u0642\u0629 \u0644\u0628\u062d\u062b\u0643 \u0627\u0644\u0633\u0627\u0628\u0642.',
      time: '\u0623\u0645\u0633 6:00 \u0645',
      isRead: true,
      day: '\u0623\u0645\u0633',
    ),

    // ===== THIS WEEK =====
    _AppNotification(
      type: _NType.discount,
      title: '\u0639\u0631\u0636 \u0627\u0644\u062c\u0645\u0639\u0629 \u0627\u0644\u0628\u064a\u0636\u0627\u0621 \ud83d\udcab',
      body: '\u062e\u0635\u0648\u0645\u0627\u062a \u062a\u0635\u0644 \u0625\u0644\u0649 40% \u0639\u0644\u0649 \u062c\u0645\u064a\u0639 \u062e\u062f\u0645\u0627\u062a \u0627\u0644\u062a\u0634\u0637\u064a\u0628 \u0648\u0627\u0644\u062a\u0635\u0645\u064a\u0645 \u0627\u0644\u062f\u0627\u062e\u0644\u064a. \u0627\u0644\u0639\u0631\u0636 \u0644\u0641\u062a\u0631\u0629 \u0645\u062d\u062f\u0648\u062f\u0629!',
      time: '\u0645\u0646\u0630 3 \u0623\u064a\u0627\u0645',
      isRead: true,
      day: '\u0647\u0630\u0627 \u0627\u0644\u0623\u0633\u0628\u0648\u0639',
    ),
    _AppNotification(
      type: _NType.alert,
      title: '\u062a\u0645\u062a \u0627\u0644\u0645\u0648\u0627\u0641\u0642\u0629 \u0639\u0644\u0649 \u0625\u0639\u0644\u0627\u0646\u0643',
      body: '\u062a\u0645 \u0646\u0634\u0631 \u0625\u0639\u0644\u0627\u0646 "\u0634\u0642\u0629 \u0644\u0644\u0628\u064a\u0639 \u0641\u064a \u062d\u064a \u0627\u0644\u0639\u0644\u064a\u0627" \u0628\u0646\u062c\u0627\u062d. \u064a\u0645\u0643\u0646\u0643 \u0645\u062a\u0627\u0628\u0639\u062a\u0647 \u0645\u0646 \u0625\u0639\u0644\u0627\u0646\u0627\u062a\u0643.',
      time: '\u0645\u0646\u0630 5 \u0623\u064a\u0627\u0645',
      isRead: true,
      day: '\u0647\u0630\u0627 \u0627\u0644\u0623\u0633\u0628\u0648\u0639',
    ),
    _AppNotification(
      type: _NType.offer,
      title: '\u0645\u0634\u0631\u0648\u0639 \u062c\u062f\u064a\u062f \u0641\u064a \u0627\u0644\u0631\u064a\u0627\u0636',
      body: '\u062a\u0645 \u0625\u0636\u0627\u0641\u0629 \u0645\u0634\u0631\u0648\u0639 \u0633\u0643\u0646\u064a \u062c\u062f\u064a\u062f \u0641\u064a \u0634\u0645\u0627\u0644 \u0627\u0644\u0631\u064a\u0627\u0636 \u0628\u0623\u0633\u0639\u0627\u0631 \u062a\u0628\u062f\u0623 \u0645\u0646 800,000 \u0631\u064a\u0627\u0644',
      time: '\u0645\u0646\u0630 \u0623\u0633\u0628\u0648\u0639',
      isRead: true,
      day: '\u0647\u0630\u0627 \u0627\u0644\u0623\u0633\u0628\u0648\u0639',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final unreadCount = _notifications.where((n) => !n.isRead).length;

    // Group by day
    final grouped = <String, List<_AppNotification>>{};
    for (final n in _notifications) {
      grouped.putIfAbsent(n.day, () => []).add(n);
    }

    return Scaffold(
      body: Column(
        children: [
          // ===== HEADER =====
          Container(
            color: theme.scaffoldBackgroundColor.withOpacity(0.75),
            padding: EdgeInsets.fromLTRB(16, MediaQuery.of(context).padding.top + 12, 16, 12),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.arrow_forward_ios, size: 18, color: theme.colorScheme.onSurface),
                  ),
                ),
                const SizedBox(width: 12),
                Text('\u0627\u0644\u062a\u0646\u0628\u064a\u0647\u0627\u062a', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                const Spacer(),
                if (unreadCount > 0)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.error.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '$unreadCount \u062c\u062f\u064a\u062f\u0629',
                      style: TextStyle(color: AppColors.error, fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      for (final n in _notifications) { n.isRead = true; }
                    });
                  },
                  child: Text(
                    '\u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u0643\u0644',
                    style: TextStyle(color: AppColors.primary, fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),

          // ===== NOTIFICATIONS LIST =====
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              children: [
                for (final entry in grouped.entries) ...[
                  _daySectionLabel(theme, entry.key),
                  const SizedBox(height: 8),
                  ...entry.value.map((n) => _buildNotificationCard(theme, n)),
                  const SizedBox(height: 12),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _daySectionLabel(ThemeData theme, String label) {
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 2),
      child: Text(label, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700, color: theme.colorScheme.onSurface.withOpacity(0.5))),
    );
  }

  Widget _buildNotificationCard(ThemeData theme, _AppNotification n) {
    Color iconBg;
    IconData icon;
    Color iconColor;

    switch (n.type) {
      case _NType.discount:
        iconBg = const Color(0xFFFEF3C7);
        icon = Iconsax.discount_shape;
        iconColor = const Color(0xFFD97706);
        break;
      case _NType.offer:
        iconBg = const Color(0xFFDBEAFE);
        icon = Iconsax.tag;
        iconColor = AppColors.primary;
        break;
      case _NType.alert:
        iconBg = const Color(0xFFD1FAE5);
        icon = Iconsax.info_circle;
        iconColor = const Color(0xFF059669);
        break;
    }

    return GestureDetector(
      onTap: () {
        setState(() { n.isRead = true; });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: n.isRead ? theme.colorScheme.surface : AppColors.primary.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16),
          border: n.isRead ? null : Border.all(color: AppColors.primary.withOpacity(0.12)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon
            Container(
              width: 46, height: 46,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, size: 22, color: iconColor),
            ),
            const SizedBox(width: 12),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          n.title,
                          style: theme.textTheme.bodyMedium?.copyWith(fontWeight: n.isRead ? FontWeight.w500 : FontWeight.w700),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (!n.isRead)
                        Container(
                          width: 8, height: 8,
                          decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    n.body,
                    style: TextStyle(
                      fontSize: 12.5,
                      color: theme.colorScheme.onSurface.withOpacity(n.isRead ? 0.5 : 0.7),
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Iconsax.clock, size: 13, color: theme.colorScheme.onSurface.withOpacity(0.35)),
                      const SizedBox(width: 4),
                      Text(n.time, style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurface.withOpacity(0.4))),
                      const Spacer(),
                      _typeLabel(n.type),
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

  Widget _typeLabel(_NType type) {
    String label;
    Color color;
    switch (type) {
      case _NType.discount:
        label = '\u062e\u0635\u0645';
        color = const Color(0xFFD97706);
        break;
      case _NType.offer:
        label = '\u0639\u0631\u0636';
        color = AppColors.primary;
        break;
      case _NType.alert:
        label = '\u062a\u0646\u0628\u064a\u0647';
        color = const Color(0xFF059669);
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(label, style: TextStyle(fontSize: 10, color: color, fontWeight: FontWeight.w600)),
    );
  }
}

enum _NType { discount, offer, alert }

class _AppNotification {
  final _NType type;
  final String title;
  final String body;
  final String time;
  bool isRead;
  final String day;

  _AppNotification({
    required this.type,
    required this.title,
    required this.body,
    required this.time,
    required this.isRead,
    required this.day,
  });
}
