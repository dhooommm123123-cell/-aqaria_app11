import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class RevenueScreen extends StatefulWidget {
  const RevenueScreen({super.key});

  @override
  State<RevenueScreen> createState() => _RevenueScreenState();
}

class _RevenueScreenState extends State<RevenueScreen> {
  int _selectedPeriod = 0; // 0=month, 1=quarter, 2=year

  final _monthlyData = <_MonthRevenue>[
    _MonthRevenue('\u064a\u0646\u0627\u064a\u0631', 28000, 15000, 13000),
    _MonthRevenue('\u0641\u0628\u0631\u0627\u064a\u0631', 35000, 18000, 17000),
    _MonthRevenue('\u0645\u0627\u0631\u0633', 42000, 22000, 20000),
    _MonthRevenue('\u0623\u0628\u0631\u064a\u0644', 38000, 20000, 18000),
    _MonthRevenue('\u0645\u0627\u064a\u0648', 50000, 27000, 23000),
    _MonthRevenue('\u064a\u0648\u0646\u064a\u0648', 45200, 24000, 21200),
  ];

  final _subscriptions = <_Subscription>[
    _Subscription('\u0645\u0643\u062a\u0628 \u0627\u0644\u0623\u0645\u0627\u0646\u0629 \u0627\u0644\u0639\u0642\u0627\u0631\u064a\u0629', '\u0627\u0644\u0628\u0627\u0642\u0629 \u0627\u0644\u0645\u0645\u064a\u0632\u0629', 1200, '\u0645\u0641\u0639\u0644', '\u064a\u0646\u062a\u0647\u064a 15/07', true),
    _Subscription('\u0634\u0631\u0643\u0629 \u062f\u0627\u0631 \u0627\u0644\u0639\u0642\u0627\u0631', '\u0627\u0644\u0628\u0627\u0642\u0629 \u0627\u0644\u0630\u0647\u0628\u064a\u0629', 2500, '\u0645\u0641\u0639\u0644', '\u064a\u0646\u062a\u0647\u064a 20/08', true),
    _Subscription('\u0645\u0643\u062a\u0628 \u0627\u0644\u0646\u062e\u0628\u0629', '\u0627\u0644\u0628\u0627\u0642\u0629 \u0627\u0644\u0623\u0633\u0627\u0633\u064a\u0629', 500, '\u0645\u0646\u062a\u0647\u064a', '\u0627\u0646\u062a\u0647\u0649 01/06', false),
    _Subscription('\u0645\u0624\u0633\u0633\u0629 \u0627\u0644\u0628\u0646\u0627\u0621 \u0627\u0644\u062d\u062f\u064a\u062b', '\u0627\u0644\u0628\u0627\u0642\u0629 \u0627\u0644\u0645\u0645\u064a\u0632\u0629', 1200, '\u0645\u0641\u0639\u0644', '\u064a\u0646\u062a\u0647\u064a 10/09', true),
    _Subscription('\u0645\u0643\u062a\u0628 \u0627\u0644\u0645\u0633\u062a\u0642\u0628\u0644', '\u0627\u0644\u0628\u0627\u0642\u0629 \u0627\u0644\u0623\u0633\u0627\u0633\u064a\u0629', 500, '\u0645\u0641\u0639\u0644', '\u064a\u0646\u062a\u0647\u064a 05/07', true),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final totalRevenue = _monthlyData.fold<double>(0, (s, m) => s + m.total);
    final totalSubs = _monthlyData.fold<double>(0, (s, m) => s + m.subscriptions);
    final totalComm = _monthlyData.fold<double>(0, (s, m) => s + m.commissions);

    return Scaffold(
      body: Column(
        children: [
          // HEADER
          Container(
            color: theme.scaffoldBackgroundColor.withOpacity(0.75),
            padding: EdgeInsets.fromLTRB(16, MediaQuery.of(context).padding.top + 12, 16, 14),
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
                    Text('\u0627\u0644\u0625\u064a\u0631\u0627\u062f\u0627\u062a \u0648\u0627\u0644\u0623\u0631\u0628\u0627\u062d', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                  ],
                ),
                const SizedBox(height: 14),
                // Period selector
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(12)),
                  child: Row(
                    children: [
                      _periodTab(theme, '\u0634\u0647\u0631\u064a', 0),
                      _periodTab(theme, '\u0631\u0628\u0639 \u0633\u0646\u0648\u064a', 1),
                      _periodTab(theme, '\u0633\u0646\u0648\u064a', 2),
                    ],
                  ),
                ),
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
                  // Total Revenue Card
                  _revenueCard(theme, totalRevenue, totalSubs, totalComm),
                  const SizedBox(height: 20),

                  // Monthly Breakdown
                  Text('\u0627\u0644\u062a\u0641\u0627\u0635\u064a\u0644 \u0627\u0644\u0634\u0647\u0631\u064a\u0629', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 10),
                  ...List.generate(_monthlyData.length, (i) => _monthCard(theme, _monthlyData[_monthlyData.length - 1 - i])),
                  const SizedBox(height: 20),

                  // Subscriptions
                  Text('\u0627\u0644\u0627\u0634\u062a\u0631\u0627\u0643\u0627\u062a \u0627\u0644\u0646\u0634\u0637\u0629', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 10),
                  ...List.generate(_subscriptions.length, (i) => _subCard(theme, _subscriptions[i])),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _periodTab(ThemeData theme, String label, int index) {
    final sel = _selectedPeriod == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedPeriod = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: sel ? const Color(0xFF8B5CF6) : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(label, textAlign: TextAlign.center, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: sel ? Colors.white : theme.colorScheme.onSurface.withOpacity(0.5))),
        ),
      ),
    );
  }

  Widget _revenueCard(ThemeData theme, double total, double subs, double comm) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF8B5CF6), Color(0xFF6366F1)]),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: const Color(0xFF8B5CF6).withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 8))],
      ),
      child: Column(
        children: [
          const Text('\u0625\u062c\u0645\u0627\u0644\u064a \u0627\u0644\u0625\u064a\u0631\u0627\u062f\u0627\u062a', style: TextStyle(color: Colors.white70, fontSize: 13)),
          const SizedBox(height: 6),
          Text('${_formatNum(total)} \u0631.\u0633', style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(10)),
            child: const Text('+23% \u0639\u0646 \u0627\u0644\u0641\u062a\u0631\u0629 \u0627\u0644\u0633\u0627\u0628\u0642\u0629', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w500)),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    const Icon(Iconsax.crown_1, size: 20, color: Colors.white70),
                    const SizedBox(height: 4),
                    Text('${_formatNum(subs)} \u0631.\u0633', style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
                    const Text('\u0627\u0634\u062a\u0631\u0627\u0643\u0627\u062a', style: TextStyle(color: Colors.white60, fontSize: 10)),
                  ],
                ),
              ),
              Container(width: 1, height: 40, color: Colors.white24),
              Expanded(
                child: Column(
                  children: [
                    const Icon(Iconsax.percentage_circle, size: 20, color: Colors.white70),
                    const SizedBox(height: 4),
                    Text('${_formatNum(comm)} \u0631.\u0633', style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
                    const Text('\u0639\u0645\u0648\u0644\u0627\u062a', style: TextStyle(color: Colors.white60, fontSize: 10)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _monthCard(ThemeData theme, _MonthRevenue m) {
    final maxVal = _monthlyData.map((d) => d.total).reduce((a, b) => a > b ? a : b);
    final ratio = m.total / maxVal;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(m.month, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
              const Spacer(),
              Text('${_formatNum(m.total)} \u0631.\u0633', style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700, color: const Color(0xFF8B5CF6))),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: ratio,
              backgroundColor: const Color(0xFF8B5CF6).withOpacity(0.08),
              valueColor: const AlwaysStoppedAnimation(Color(0xFF8B5CF6)),
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _miniTag('\u0627\u0634\u062a\u0631\u0627\u0643\u0627\u062a: ${_formatNum(m.subscriptions)}', const Color(0xFF3B82F6)),
              const SizedBox(width: 8),
              _miniTag('\u0639\u0645\u0648\u0644\u0627\u062a: ${_formatNum(m.commissions)}', const Color(0xFF10B981)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _miniTag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(color: color.withOpacity(0.08), borderRadius: BorderRadius.circular(6)),
      child: Text(text, style: TextStyle(fontSize: 10, color: color, fontWeight: FontWeight.w500)),
    );
  }

  Widget _subCard(ThemeData theme, _Subscription s) {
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
            width: 42, height: 42,
            decoration: BoxDecoration(
              color: (s.isActive ? const Color(0xFF8B5CF6) : const Color(0xFF9CA3AF)).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Iconsax.crown_1, size: 19, color: s.isActive ? const Color(0xFF8B5CF6) : const Color(0xFF9CA3AF)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.name, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Text(s.plan, style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurface.withOpacity(0.5))),
                    const SizedBox(width: 8),
                    Text(s.expiry, style: TextStyle(fontSize: 10, color: theme.colorScheme.onSurface.withOpacity(0.35))),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('${s.amount} \u0631.\u0633', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF8B5CF6))),
              const SizedBox(height: 2),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: (s.isActive ? const Color(0xFF10B981) : const Color(0xFFEF4444)).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(s.status, style: TextStyle(fontSize: 9, fontWeight: FontWeight.w600, color: s.isActive ? const Color(0xFF10B981) : const Color(0xFFEF4444))),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatNum(double n) {
    if (n >= 1000) {
      return n.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]},');
    }
    return n.toStringAsFixed(0);
  }
}

class _MonthRevenue {
  final String month;
  final double total, subscriptions, commissions;
  const _MonthRevenue(this.month, this.total, this.subscriptions, this.commissions);
}

class _Subscription {
  final String name, plan, status, expiry;
  final int amount;
  final bool isActive;
  const _Subscription(this.name, this.plan, this.amount, this.status, this.expiry, this.isActive);
}
