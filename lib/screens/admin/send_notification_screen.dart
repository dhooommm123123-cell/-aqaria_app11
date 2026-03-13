import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class SendNotificationScreen extends StatefulWidget {
  const SendNotificationScreen({super.key});

  @override
  State<SendNotificationScreen> createState() => _SendNotificationScreenState();
}

class _SendNotificationScreenState extends State<SendNotificationScreen> {
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();
  int _selectedType = 0; // 0=offer, 1=discount, 2=alert
  int _selectedAudience = 0; // 0=all, 1=clients, 2=agents
  bool _isSending = false;

  final _types = [
    _NotiType('\u0639\u0631\u0636', Iconsax.tag, const Color(0xFF3B82F6)),
    _NotiType('\u062e\u0635\u0645', Iconsax.discount_shape, const Color(0xFF10B981)),
    _NotiType('\u062a\u0646\u0628\u064a\u0647', Iconsax.warning_2, const Color(0xFFF59E0B)),
  ];

  final _audiences = ['\u0627\u0644\u062c\u0645\u064a\u0639', '\u0627\u0644\u0639\u0645\u0644\u0627\u0621 \u0641\u0642\u0637', '\u0627\u0644\u0648\u0643\u0644\u0627\u0621 \u0641\u0642\u0637'];

  final _sentHistory = <_SentNoti>[
    _SentNoti('\u0639\u0631\u0636 \u062e\u0627\u0635 \u0639\u0644\u0649 \u0627\u0644\u0627\u0634\u062a\u0631\u0627\u0643\u0627\u062a', '\u0639\u0631\u0636', '\u0627\u0644\u062c\u0645\u064a\u0639', '\u0645\u0646\u0630 \u0633\u0627\u0639\u0629', 1248),
    _SentNoti('\u062a\u062d\u062f\u064a\u062b \u0633\u064a\u0627\u0633\u0629 \u0627\u0644\u0627\u0633\u062a\u062e\u062f\u0627\u0645', '\u062a\u0646\u0628\u064a\u0647', '\u0627\u0644\u062c\u0645\u064a\u0639', '\u0645\u0646\u0630 \u064a\u0648\u0645', 1200),
    _SentNoti('\u062e\u0635\u0645 20% \u0644\u0644\u0648\u0643\u0644\u0627\u0621 \u0627\u0644\u062c\u062f\u062f', '\u062e\u0635\u0645', '\u0627\u0644\u0648\u0643\u0644\u0627\u0621 \u0641\u0642\u0637', '\u0645\u0646\u0630 3 \u0623\u064a\u0627\u0645', 85),
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Column(
        children: [
          // HEADER
          Container(
            color: theme.scaffoldBackgroundColor.withOpacity(0.75),
            padding: EdgeInsets.fromLTRB(16, MediaQuery.of(context).padding.top + 12, 16, 14),
            child: Row(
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
                Text('\u0625\u0631\u0633\u0627\u0644 \u062a\u0646\u0628\u064a\u0647', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
              ],
            ),
          ),

          // CONTENT
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Notification Type
                  Text('\u0646\u0648\u0639 \u0627\u0644\u062a\u0646\u0628\u064a\u0647', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  Row(
                    children: List.generate(_types.length, (i) {
                      final t = _types[i];
                      final sel = _selectedType == i;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _selectedType = i),
                          child: Container(
                            margin: EdgeInsets.only(left: i > 0 ? 8 : 0),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            decoration: BoxDecoration(
                              color: sel ? t.color.withOpacity(0.12) : theme.colorScheme.surface,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: sel ? t.color : theme.colorScheme.onSurface.withOpacity(0.08), width: sel ? 1.5 : 1),
                            ),
                            child: Column(
                              children: [
                                Icon(t.icon, size: 22, color: sel ? t.color : theme.colorScheme.onSurface.withOpacity(0.35)),
                                const SizedBox(height: 6),
                                Text(t.label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: sel ? t.color : theme.colorScheme.onSurface.withOpacity(0.5))),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 20),

                  // Audience
                  Text('\u0627\u0644\u0641\u0626\u0629 \u0627\u0644\u0645\u0633\u062a\u0647\u062f\u0641\u0629', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: List.generate(_audiences.length, (i) {
                      final sel = _selectedAudience == i;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedAudience = i),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                          decoration: BoxDecoration(
                            color: sel ? const Color(0xFF3B82F6) : theme.colorScheme.surface,
                            borderRadius: BorderRadius.circular(12),
                            border: sel ? null : Border.all(color: theme.colorScheme.onSurface.withOpacity(0.08)),
                          ),
                          child: Text(_audiences[i], style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: sel ? Colors.white : theme.colorScheme.onSurface.withOpacity(0.5))),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 20),

                  // Title
                  Text('\u0639\u0646\u0648\u0627\u0646 \u0627\u0644\u062a\u0646\u0628\u064a\u0647', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  _inputField(theme, _titleController, '\u0627\u0643\u062a\u0628 \u0639\u0646\u0648\u0627\u0646 \u0627\u0644\u062a\u0646\u0628\u064a\u0647...', 1),
                  const SizedBox(height: 16),

                  // Body
                  Text('\u0646\u0635 \u0627\u0644\u062a\u0646\u0628\u064a\u0647', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  _inputField(theme, _bodyController, '\u0627\u0643\u062a\u0628 \u0646\u0635 \u0627\u0644\u062a\u0646\u0628\u064a\u0647 \u0628\u0627\u0644\u062a\u0641\u0635\u064a\u0644...', 4),
                  const SizedBox(height: 20),

                  // Send Button
                  GestureDetector(
                    onTap: _isSending ? null : _sendNotification,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Color(0xFF3B82F6), Color(0xFF1D4ED8)]),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [BoxShadow(color: const Color(0xFF3B82F6).withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 4))],
                      ),
                      child: _isSending
                          ? const Center(child: SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)))
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Icon(Iconsax.send_2, size: 18, color: Colors.white),
                                SizedBox(width: 8),
                                Text('\u0625\u0631\u0633\u0627\u0644 \u0627\u0644\u062a\u0646\u0628\u064a\u0647', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
                              ],
                            ),
                    ),
                  ),
                  const SizedBox(height: 28),

                  // History
                  Text('\u0633\u062c\u0644 \u0627\u0644\u0625\u0631\u0633\u0627\u0644', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 10),
                  ...List.generate(_sentHistory.length, (i) => _historyCard(theme, _sentHistory[i])),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputField(ThemeData theme, TextEditingController ctrl, String hint, int maxLines) {
    return Container(
      decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(14)),
      child: TextField(
        controller: ctrl,
        maxLines: maxLines,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(fontSize: 13, color: theme.colorScheme.onSurface.withOpacity(0.35)),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(14),
        ),
      ),
    );
  }

  Widget _historyCard(ThemeData theme, _SentNoti n) {
    final color = n.type == '\u0639\u0631\u0636' ? const Color(0xFF3B82F6) : n.type == '\u062e\u0635\u0645' ? const Color(0xFF10B981) : const Color(0xFFF59E0B);
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Icon(Iconsax.send_2, size: 18, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(n.title, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 3),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(5)),
                      child: Text(n.type, style: TextStyle(fontSize: 9, fontWeight: FontWeight.w600, color: color)),
                    ),
                    const SizedBox(width: 6),
                    Text(n.audience, style: TextStyle(fontSize: 10, color: theme.colorScheme.onSurface.withOpacity(0.4))),
                    const SizedBox(width: 6),
                    Text(n.time, style: TextStyle(fontSize: 10, color: theme.colorScheme.onSurface.withOpacity(0.35))),
                  ],
                ),
              ],
            ),
          ),
          Column(
            children: [
              Text('${n.reached}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF3B82F6))),
              Text('\u0648\u0635\u0644', style: TextStyle(fontSize: 9, color: theme.colorScheme.onSurface.withOpacity(0.4))),
            ],
          ),
        ],
      ),
    );
  }

  void _sendNotification() async {
    if (_titleController.text.isEmpty || _bodyController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('\u064a\u0631\u062c\u0649 \u0645\u0644\u0621 \u062c\u0645\u064a\u0639 \u0627\u0644\u062d\u0642\u0648\u0644'),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          backgroundColor: const Color(0xFFEF4444),
        ),
      );
      return;
    }

    setState(() => _isSending = true);
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _sentHistory.insert(0, _SentNoti(
        _titleController.text,
        _types[_selectedType].label,
        _audiences[_selectedAudience],
        '\u0627\u0644\u0622\u0646',
        _selectedAudience == 0 ? 1248 : _selectedAudience == 1 ? 950 : 85,
      ));
      _titleController.clear();
      _bodyController.clear();
      _isSending = false;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('\u062a\u0645 \u0625\u0631\u0633\u0627\u0644 \u0627\u0644\u062a\u0646\u0628\u064a\u0647 \u0628\u0646\u062c\u0627\u062d ✅'),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          backgroundColor: const Color(0xFF10B981),
        ),
      );
    }
  }
}

class _NotiType {
  final String label;
  final IconData icon;
  final Color color;
  const _NotiType(this.label, this.icon, this.color);
}

class _SentNoti {
  final String title, type, audience, time;
  final int reached;
  const _SentNoti(this.title, this.type, this.audience, this.time, this.reached);
}
