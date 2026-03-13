import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final _reports = <_ReportItem>[
    _ReportItem('\u0625\u0639\u0644\u0627\u0646 \u0645\u062e\u0627\u0644\u0641 - \u0641\u064a\u0644\u0627 \u062d\u064a \u0627\u0644\u0639\u0644\u064a\u0627', '\u0645\u062d\u0645\u062f \u0639\u0628\u062f\u0627\u0644\u0644\u0647', '\u0627\u0644\u0625\u0639\u0644\u0627\u0646 \u064a\u062d\u062a\u0648\u064a \u0639\u0644\u0649 \u0645\u0639\u0644\u0648\u0645\u0627\u062a \u0645\u0636\u0644\u0644\u0629 \u0639\u0646 \u0627\u0644\u0645\u0633\u0627\u062d\u0629', _RStatus.fresh, '\u0645\u0646\u0630 \u0633\u0627\u0639\u0629'),
    _ReportItem('\u0645\u0634\u0643\u0644\u0629 \u0641\u064a \u0627\u0644\u062f\u0641\u0639', '\u0633\u0627\u0631\u0629 \u0627\u0644\u0642\u062d\u0637\u0627\u0646\u064a', '\u0644\u0645 \u064a\u062a\u0645 \u062e\u0635\u0645 \u0627\u0644\u0645\u0628\u0644\u063a \u0628\u0634\u0643\u0644 \u0635\u062d\u064a\u062d', _RStatus.inProgress, '\u0645\u0646\u0630 3 \u0633\u0627\u0639\u0627\u062a'),
    _ReportItem('\u0627\u0642\u062a\u0631\u0627\u062d \u062a\u062d\u0633\u064a\u0646 \u0627\u0644\u0628\u062d\u062b', '\u0641\u0647\u062f \u0627\u0644\u062f\u0648\u0633\u0631\u064a', '\u064a\u0631\u062c\u0649 \u0625\u0636\u0627\u0641\u0629 \u0641\u0644\u062a\u0631 \u062d\u0633\u0628 \u0627\u0644\u062d\u064a', _RStatus.resolved, '\u0645\u0646\u0630 \u064a\u0648\u0645'),
    _ReportItem('\u062d\u0633\u0627\u0628 \u0648\u0647\u0645\u064a', '\u062e\u0627\u0644\u062f \u0627\u0644\u0639\u0645\u0631\u064a', '\u0627\u0644\u062d\u0633\u0627\u0628 \u064a\u0646\u062a\u062d\u0644 \u0635\u0641\u0629 \u0645\u0643\u062a\u0628 \u0639\u0642\u0627\u0631\u064a', _RStatus.fresh, '\u0645\u0646\u0630 \u0633\u0627\u0639\u062a\u064a\u0646'),
    _ReportItem('\u062a\u0623\u062e\u0631 \u0641\u064a \u0627\u0644\u0631\u062f', '\u0646\u0648\u0631\u0629 \u0627\u0644\u0634\u0645\u0631\u064a', '\u0644\u0645 \u064a\u0631\u062f \u0627\u0644\u0645\u0643\u062a\u0628 \u0645\u0646\u0630 3 \u0623\u064a\u0627\u0645', _RStatus.inProgress, '\u0645\u0646\u0630 \u064a\u0648\u0645\u064a\u0646'),
    _ReportItem('\u0645\u0634\u0643\u0644\u0629 \u0641\u064a \u0627\u0644\u062e\u0631\u064a\u0637\u0629', '\u0623\u062d\u0645\u062f \u0627\u0644\u0645\u0627\u0644\u0643\u064a', '\u0627\u0644\u0645\u0648\u0642\u0639 \u0639\u0644\u0649 \u0627\u0644\u062e\u0631\u064a\u0637\u0629 \u063a\u064a\u0631 \u062f\u0642\u064a\u0642', _RStatus.resolved, '\u0645\u0646\u0630 3 \u0623\u064a\u0627\u0645'),
    _ReportItem('\u0637\u0644\u0628 \u0627\u0633\u062a\u0631\u062f\u0627\u062f', '\u0631\u064a\u0645 \u0627\u0644\u062d\u0631\u0628\u064a', '\u0623\u0631\u064a\u062f \u0627\u0633\u062a\u0631\u062f\u0627\u062f \u0631\u0633\u0648\u0645 \u0627\u0644\u0627\u0634\u062a\u0631\u0627\u0643', _RStatus.fresh, '\u0645\u0646\u0630 4 \u0633\u0627\u0639\u0627\u062a'),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fresh = _reports.where((r) => r.status == _RStatus.fresh).length;
    final inProg = _reports.where((r) => r.status == _RStatus.inProgress).length;
    final resolved = _reports.where((r) => r.status == _RStatus.resolved).length;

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
                    Text('\u0627\u0644\u0628\u0644\u0627\u063a\u0627\u062a \u0648\u0627\u0644\u0634\u0643\u0627\u0648\u0649', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                  ],
                ),
                const SizedBox(height: 14),
                // Stats row
                Row(
                  children: [
                    _miniStat(theme, '\u062c\u062f\u064a\u062f', fresh.toString(), const Color(0xFFEF4444)),
                    const SizedBox(width: 8),
                    _miniStat(theme, '\u0642\u064a\u062f \u0627\u0644\u0645\u0639\u0627\u0644\u062c\u0629', inProg.toString(), const Color(0xFFF59E0B)),
                    const SizedBox(width: 8),
                    _miniStat(theme, '\u062a\u0645 \u0627\u0644\u062d\u0644', resolved.toString(), const Color(0xFF10B981)),
                  ],
                ),
                const SizedBox(height: 10),
                TabBar(
                  controller: _tabController,
                  labelColor: const Color(0xFFEF4444),
                  unselectedLabelColor: theme.colorScheme.onSurface.withOpacity(0.45),
                  indicatorColor: const Color(0xFFEF4444),
                  indicatorSize: TabBarIndicatorSize.label,
                  labelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  tabs: [
                    Tab(text: '\u0627\u0644\u0643\u0644 (${_reports.length})'),
                    Tab(text: '\u062c\u062f\u064a\u062f ($fresh)'),
                    Tab(text: '\u0642\u064a\u062f ($inProg)'),
                    Tab(text: '\u0645\u062d\u0644\u0648\u0644 ($resolved)'),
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
                _buildReportList(theme, _reports),
                _buildReportList(theme, _reports.where((r) => r.status == _RStatus.fresh).toList()),
                _buildReportList(theme, _reports.where((r) => r.status == _RStatus.inProgress).toList()),
                _buildReportList(theme, _reports.where((r) => r.status == _RStatus.resolved).toList()),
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

  Widget _buildReportList(ThemeData theme, List<_ReportItem> reports) {
    if (reports.isEmpty) {
      return Center(child: Text('\u0644\u0627 \u062a\u0648\u062c\u062f \u0628\u0644\u0627\u063a\u0627\u062a', style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.4))));
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      itemCount: reports.length,
      itemBuilder: (context, i) {
        final r = reports[i];
        final sColor = r.status == _RStatus.fresh
            ? const Color(0xFFEF4444)
            : r.status == _RStatus.inProgress
                ? const Color(0xFFF59E0B)
                : const Color(0xFF10B981);
        final sLabel = r.status == _RStatus.fresh
            ? '\u062c\u062f\u064a\u062f'
            : r.status == _RStatus.inProgress
                ? '\u0642\u064a\u062f \u0627\u0644\u0645\u0639\u0627\u0644\u062c\u0629'
                : '\u062a\u0645 \u0627\u0644\u062d\u0644';

        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 8, offset: const Offset(0, 3))],
            border: Border(right: BorderSide(color: sColor, width: 3)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 38, height: 38,
                      decoration: BoxDecoration(color: sColor.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                      child: Icon(Iconsax.warning_2, size: 18, color: sColor),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(r.title, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              Icon(Iconsax.user, size: 12, color: theme.colorScheme.onSurface.withOpacity(0.4)),
                              const SizedBox(width: 4),
                              Text(r.reporter, style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurface.withOpacity(0.45))),
                              const SizedBox(width: 10),
                              Text(r.time, style: TextStyle(fontSize: 10, color: theme.colorScheme.onSurface.withOpacity(0.35))),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: sColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                      child: Text(sLabel, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: sColor)),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.onSurface.withOpacity(0.03),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(r.description, style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurface.withOpacity(0.6), height: 1.4)),
                ),
                if (r.status != _RStatus.resolved) ...[
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      if (r.status == _RStatus.fresh)
                        _actionBtn('\u0628\u062f\u0621 \u0627\u0644\u0645\u0639\u0627\u0644\u062c\u0629', const Color(0xFFF59E0B), () {
                          setState(() {
                            final idx = _reports.indexOf(r);
                            if (idx != -1) _reports[idx] = _ReportItem(r.title, r.reporter, r.description, _RStatus.inProgress, r.time);
                          });
                        }),
                      if (r.status == _RStatus.inProgress)
                        _actionBtn('\u062a\u0645 \u0627\u0644\u062d\u0644', const Color(0xFF10B981), () {
                          setState(() {
                            final idx = _reports.indexOf(r);
                            if (idx != -1) _reports[idx] = _ReportItem(r.title, r.reporter, r.description, _RStatus.resolved, r.time);
                          });
                        }),
                    ],
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _actionBtn(String text, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10)),
        child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
      ),
    );
  }
}

enum _RStatus { fresh, inProgress, resolved }

class _ReportItem {
  final String title, reporter, description, time;
  final _RStatus status;
  const _ReportItem(this.title, this.reporter, this.description, this.status, this.time);
}
