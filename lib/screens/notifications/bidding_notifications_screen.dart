import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';
import '../../models/notification_model.dart';
import '../../blocs/notifications/notifications_bloc.dart';
import '../projects/project_bids_screen.dart';

/// شاشة الإشعارات - متصلة بنظام المناقصات العكسية
class BiddingNotificationsScreen extends StatelessWidget {
  const BiddingNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NotificationsBloc()..add(const LoadNotifications('')),
      child: const _NotificationsView(),
    );
  }
}

class _NotificationsView extends StatelessWidget {
  const _NotificationsView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Column(
        children: [
          // ===== HEADER =====
          Container(
            color: theme.scaffoldBackgroundColor,
            padding: EdgeInsets.fromLTRB(
              16,
              MediaQuery.of(context).padding.top + 12,
              16,
              12,
            ),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.arrow_forward_ios,
                      size: 18,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  'التنبيهات',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                BlocBuilder<NotificationsBloc, NotificationsState>(
                  builder: (context, state) {
                    if (state is NotificationsLoaded && state.unreadCount > 0) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.error.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${state.unreadCount} جديدة',
                          style: const TextStyle(
                            color: AppColors.error,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      );
                    }
                    return const SizedBox();
                  },
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    context.read<NotificationsBloc>().add(
                      const MarkAllAsRead(''),
                    );
                  },
                  child: Text(
                    'قراءة الكل',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ===== NOTIFICATIONS LIST =====
          Expanded(
            child: BlocBuilder<NotificationsBloc, NotificationsState>(
              builder: (context, state) {
                if (state is NotificationsLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is NotificationsError) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Iconsax.warning_2,
                          size: 48,
                          color: theme.colorScheme.error,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          state.message,
                          style: TextStyle(color: theme.colorScheme.error),
                        ),
                      ],
                    ),
                  );
                }

                if (state is NotificationsLoaded) {
                  if (state.notifications.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Iconsax.notification,
                            size: 64,
                            color: theme.colorScheme.onSurface.withValues(
                              alpha: 0.12,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            'لا توجد إشعارات',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: theme.colorScheme.onSurface.withValues(
                                alpha: 0.35,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  final grouped = state.groupedByDay;
                  return ListView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    children: [
                      for (final entry in grouped.entries) ...[
                        _daySectionLabel(theme, entry.key),
                        const SizedBox(height: 8),
                        ...entry.value.map(
                          (n) => _buildNotificationCard(context, theme, n),
                        ),
                        const SizedBox(height: 12),
                      ],
                    ],
                  );
                }

                return const SizedBox();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _daySectionLabel(ThemeData theme, String label) {
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 2),
      child: Text(
        label,
        style: theme.textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.w700,
          color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
        ),
      ),
    );
  }

  Widget _buildNotificationCard(
    BuildContext context,
    ThemeData theme,
    AppNotification n,
  ) {
    Color iconBg;
    IconData icon;
    Color iconColor;

    switch (n.type) {
      case NotificationType.newBid:
        iconBg = const Color(0xFFDBEAFE);
        icon = Iconsax.money_send;
        iconColor = AppColors.primary;
        break;
      case NotificationType.bidAccepted:
        iconBg = const Color(0xFFD1FAE5);
        icon = Iconsax.tick_circle;
        iconColor = const Color(0xFF059669);
        break;
      case NotificationType.bidRejected:
        iconBg = const Color(0xFFFEE2E2);
        icon = Iconsax.close_circle;
        iconColor = const Color(0xFFEF4444);
        break;
      case NotificationType.projectUpdate:
        iconBg = const Color(0xFFFEF3C7);
        icon = Iconsax.info_circle;
        iconColor = const Color(0xFFD97706);
        break;
      case NotificationType.system:
        iconBg = const Color(0xFFF3E8FF);
        icon = Iconsax.notification;
        iconColor = const Color(0xFF8B5CF6);
        break;
    }

    final timeAgo = _formatTimeAgo(n.createdAt);

    return GestureDetector(
      onTap: () {
        // تعليم كمقروء
        if (!n.isRead) {
          context.read<NotificationsBloc>().add(MarkAsRead(n.id));
        }

        // التنقل حسب نوع الإشعار
        if (n.projectId != null &&
            (n.type == NotificationType.newBid ||
                n.type == NotificationType.bidAccepted)) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  ProjectBidsScreen(projectId: n.projectId!, projectTitle: ''),
            ),
          );
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: n.isRead
              ? theme.colorScheme.surface
              : AppColors.primary.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(16),
          border: n.isRead
              ? null
              : Border.all(color: AppColors.primary.withValues(alpha: 0.12)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, size: 22, color: iconColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          n.title,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: n.isRead
                                ? FontWeight.w500
                                : FontWeight.w700,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (!n.isRead)
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    n.body,
                    style: TextStyle(
                      fontSize: 12.5,
                      color: theme.colorScheme.onSurface.withValues(
                        alpha: n.isRead ? 0.5 : 0.7,
                      ),
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(
                        Iconsax.clock,
                        size: 13,
                        color: theme.colorScheme.onSurface.withValues(
                          alpha: 0.35,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        timeAgo,
                        style: TextStyle(
                          fontSize: 11,
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.4,
                          ),
                        ),
                      ),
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

  Widget _typeLabel(NotificationType type) {
    String label;
    Color color;
    switch (type) {
      case NotificationType.newBid:
        label = 'عرض جديد';
        color = AppColors.primary;
        break;
      case NotificationType.bidAccepted:
        label = 'تم القبول';
        color = const Color(0xFF059669);
        break;
      case NotificationType.bidRejected:
        label = 'مرفوض';
        color = const Color(0xFFEF4444);
        break;
      case NotificationType.projectUpdate:
        label = 'تحديث';
        color = const Color(0xFFD97706);
        break;
      case NotificationType.system:
        label = 'نظام';
        color = const Color(0xFF8B5CF6);
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  String _formatTimeAgo(DateTime time) {
    final diff = DateTime.now().difference(time);
    if (diff.inMinutes < 1) return 'الآن';
    if (diff.inMinutes < 60) return 'منذ ${diff.inMinutes} دقيقة';
    if (diff.inHours < 24) return 'منذ ${diff.inHours} ساعة';
    if (diff.inDays == 1) return 'أمس';
    if (diff.inDays < 7) return 'منذ ${diff.inDays} أيام';
    return 'منذ ${(diff.inDays / 7).floor()} أسبوع';
  }
}
