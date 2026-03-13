import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  final List<_Message> _messages = [
    _Message(
      senderName: '\u0645\u0643\u062a\u0628 \u0627\u0644\u0623\u0645\u0627\u0646\u0629 \u0627\u0644\u0639\u0642\u0627\u0631\u064a',
      avatar: 'https://i.pravatar.cc/150?img=12',
      lastMessage: '\u0645\u0631\u062d\u0628\u0627\u064b\u060c \u0644\u062f\u064a\u0646\u0627 \u0639\u0631\u0636 \u062e\u0627\u0635 \u0639\u0644\u0649 \u0641\u064a\u0644\u0627 \u0641\u064a \u062d\u064a \u0627\u0644\u0646\u062e\u064a\u0644 \u0628\u062e\u0635\u0645 15%',
      time: '\u0627\u0644\u0622\u0646',
      unreadCount: 2,
      isOnline: true,
    ),
    _Message(
      senderName: '\u0634\u0631\u0643\u0629 \u0627\u0644\u0645\u0633\u0643\u0646 \u0627\u0644\u0630\u0647\u0628\u064a',
      avatar: 'https://i.pravatar.cc/150?img=33',
      lastMessage: '\u062a\u0645 \u062a\u062d\u062f\u064a\u062b \u0633\u0639\u0631 \u0627\u0644\u0634\u0642\u0629 \u0627\u0644\u062a\u064a \u0623\u0628\u062f\u064a\u062a \u0627\u0647\u062a\u0645\u0627\u0645\u0643 \u0628\u0647\u0627',
      time: '\u0645\u0646\u0630 10 \u062f\u0642\u0627\u0626\u0642',
      unreadCount: 1,
      isOnline: true,
    ),
    _Message(
      senderName: '\u0645\u0624\u0633\u0633\u0629 \u0627\u0644\u0628\u0646\u0627\u0621 \u0627\u0644\u062d\u062f\u064a\u062b',
      avatar: 'https://i.pravatar.cc/150?img=56',
      lastMessage: '\u0639\u0631\u0636 \u062d\u0635\u0631\u064a: \u062e\u0635\u0645 20% \u0639\u0644\u0649 \u062e\u062f\u0645\u0627\u062a \u0627\u0644\u062a\u0634\u0637\u064a\u0628 \u0644\u0647\u0630\u0627 \u0627\u0644\u0634\u0647\u0631 \ud83c\udf89',
      time: '\u0645\u0646\u0630 \u0633\u0627\u0639\u0629',
      unreadCount: 0,
      isOnline: false,
    ),
    _Message(
      senderName: '\u0645\u0643\u062a\u0628 \u0627\u0644\u0631\u064a\u0627\u0636 \u0644\u0644\u062a\u0642\u064a\u064a\u0645',
      avatar: 'https://i.pravatar.cc/150?img=60',
      lastMessage: '\u062a\u0645 \u0625\u0635\u062f\u0627\u0631 \u062a\u0642\u0631\u064a\u0631 \u0627\u0644\u062a\u0642\u064a\u064a\u0645 \u0627\u0644\u0639\u0642\u0627\u0631\u064a \u0644\u0639\u0642\u0627\u0631\u0643',
      time: '\u0645\u0646\u0630 3 \u0633\u0627\u0639\u0627\u062a',
      unreadCount: 0,
      isOnline: false,
    ),
    _Message(
      senderName: '\u0634\u0631\u0643\u0629 \u0627\u0644\u0646\u0642\u0644 \u0627\u0644\u0633\u0631\u064a\u0639',
      avatar: 'https://i.pravatar.cc/150?img=15',
      lastMessage: '\u062a\u0645 \u062a\u0623\u0643\u064a\u062f \u0645\u0648\u0639\u062f \u0627\u0644\u0646\u0642\u0644 \u064a\u0648\u0645 \u0627\u0644\u062e\u0645\u064a\u0633 \u0627\u0644\u0642\u0627\u062f\u0645',
      time: '\u0623\u0645\u0633',
      unreadCount: 0,
      isOnline: true,
    ),
    _Message(
      senderName: '\u0645\u0635\u0645\u0645 \u0627\u0644\u062f\u064a\u0643\u0648\u0631 \u0623\u062d\u0645\u062f',
      avatar: 'https://i.pravatar.cc/150?img=68',
      lastMessage: '\u0625\u0644\u064a\u0643 \u0627\u0644\u062a\u0635\u0627\u0645\u064a\u0645 \u0627\u0644\u0645\u0628\u062f\u0626\u064a\u0629 \u0644\u0644\u0641\u064a\u0644\u0627\u060c \u0623\u0631\u062c\u0648 \u0645\u0631\u0627\u062c\u0639\u062a\u0647\u0627',
      time: '\u0645\u0646\u0630 \u064a\u0648\u0645\u064a\u0646',
      unreadCount: 0,
      isOnline: false,
    ),
    _Message(
      senderName: '\u0628\u0646\u0643 \u0627\u0644\u062a\u0645\u0648\u064a\u0644 \u0627\u0644\u0639\u0642\u0627\u0631\u064a',
      avatar: 'https://i.pravatar.cc/150?img=20',
      lastMessage: '\u062a\u0645\u062a \u0627\u0644\u0645\u0648\u0627\u0641\u0642\u0629 \u0639\u0644\u0649 \u0637\u0644\u0628 \u0627\u0644\u062a\u0645\u0648\u064a\u0644 \u0627\u0644\u062e\u0627\u0635 \u0628\u0643 \u2705',
      time: '\u0645\u0646\u0630 3 \u0623\u064a\u0627\u0645',
      unreadCount: 0,
      isOnline: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final unreadMessages = _messages.where((m) => m.unreadCount > 0).toList();
    final readMessages = _messages.where((m) => m.unreadCount == 0).toList();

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
                Text('\u0627\u0644\u0631\u0633\u0627\u0626\u0644', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${unreadMessages.length} \u063a\u064a\u0631 \u0645\u0642\u0631\u0648\u0621\u0629',
                    style: TextStyle(color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),

          // ===== SEARCH BAR =====
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Container(
              height: 46,
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(14),
              ),
              child: TextField(
                textDirection: TextDirection.rtl,
                decoration: InputDecoration(
                  hintText: '\u0628\u062d\u062b \u0641\u064a \u0627\u0644\u0631\u0633\u0627\u0626\u0644...',
                  hintStyle: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.4), fontSize: 14),
                  prefixIcon: Icon(Iconsax.search_normal, size: 20, color: theme.colorScheme.onSurface.withOpacity(0.4)),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              ),
            ),
          ),

          // ===== MESSAGES LIST =====
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              children: [
                if (unreadMessages.isNotEmpty) ...[
                  _sectionLabel(theme, '\u0631\u0633\u0627\u0626\u0644 \u062c\u062f\u064a\u062f\u0629'),
                  const SizedBox(height: 8),
                  ...unreadMessages.map((m) => _buildMessageTile(theme, m)),
                  const SizedBox(height: 16),
                ],
                if (readMessages.isNotEmpty) ...[
                  _sectionLabel(theme, '\u0631\u0633\u0627\u0626\u0644 \u0633\u0627\u0628\u0642\u0629'),
                  const SizedBox(height: 8),
                  ...readMessages.map((m) => _buildMessageTile(theme, m)),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(ThemeData theme, String label) {
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 2),
      child: Text(label, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700, color: theme.colorScheme.onSurface.withOpacity(0.5))),
    );
  }

  Widget _buildMessageTile(ThemeData theme, _Message msg) {
    final bool isUnread = msg.unreadCount > 0;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: isUnread ? AppColors.primary.withOpacity(0.06) : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: isUnread ? Border.all(color: AppColors.primary.withOpacity(0.15)) : null,
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        leading: Stack(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: theme.colorScheme.surface,
              child: ClipOval(
                child: Image.network(
                  msg.avatar,
                  width: 52, height: 52, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Icon(Iconsax.user, size: 24, color: theme.colorScheme.onSurface.withOpacity(0.4)),
                ),
              ),
            ),
            if (msg.isOnline)
              Positioned(
                bottom: 0, left: 0,
                child: Container(
                  width: 14, height: 14,
                  decoration: BoxDecoration(
                    color: const Color(0xFF10B981),
                    shape: BoxShape.circle,
                    border: Border.all(color: theme.colorScheme.surface, width: 2),
                  ),
                ),
              ),
          ],
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                msg.senderName,
                style: theme.textTheme.bodyLarge?.copyWith(fontWeight: isUnread ? FontWeight.w700 : FontWeight.w500),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Text(
              msg.time,
              style: TextStyle(fontSize: 11, color: isUnread ? AppColors.primary : theme.colorScheme.onSurface.withOpacity(0.4)),
            ),
          ],
        ),
        subtitle: Row(
          children: [
            Expanded(
              child: Text(
                msg.lastMessage,
                style: TextStyle(
                  fontSize: 13,
                  color: isUnread ? theme.colorScheme.onSurface.withOpacity(0.8) : theme.colorScheme.onSurface.withOpacity(0.5),
                  fontWeight: isUnread ? FontWeight.w500 : FontWeight.w400,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (isUnread)
              Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                child: Text('${msg.unreadCount}', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
              ),
          ],
        ),
        onTap: () {
          // open chat detail (future)
        },
      ),
    );
  }
}

class _Message {
  final String senderName;
  final String avatar;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final bool isOnline;

  const _Message({
    required this.senderName,
    required this.avatar,
    required this.lastMessage,
    required this.time,
    required this.unreadCount,
    required this.isOnline,
  });
}
