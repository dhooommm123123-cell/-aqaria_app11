const fs = require('fs');
const path = require('path');
const base = 'C:\\Users\\prns-\\Desktop\\aqari_app\\lib';

// projects_screen.dart
fs.writeFileSync(path.join(base, 'screens', 'projects', 'projects_screen.dart'), `import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              Text('\u0627\u0644\u0645\u0634\u0627\u0631\u064A\u0639', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text('\u0623\u062D\u062F\u062B \u0627\u0644\u0645\u0634\u0627\u0631\u064A\u0639 \u0627\u0644\u0639\u0642\u0627\u0631\u064A\u0629 \u0642\u064A\u062F \u0627\u0644\u062A\u0646\u0641\u064A\u0630', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withOpacity(0.6))),
              const SizedBox(height: 24),
              _projectCard(theme, '\u0645\u0634\u0631\u0648\u0639 \u0648\u0627\u062D\u0629 \u0627\u0644\u0646\u062E\u064A\u0644', '\u0627\u0644\u0631\u064A\u0627\u0636 - \u062D\u064A \u0627\u0644\u0646\u062E\u064A\u0644', 75, '1,200,000 - 2,500,000 \u0631\u064A\u0627\u0644', 'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=800'),
              _projectCard(theme, '\u0623\u0628\u0631\u0627\u062C \u0627\u0644\u0645\u0645\u0644\u0643\u0629 \u0627\u0644\u0633\u0643\u0646\u064A\u0629', '\u062C\u062F\u0629 - \u0627\u0644\u0643\u0648\u0631\u0646\u064A\u0634', 45, '800,000 - 1,800,000 \u0631\u064A\u0627\u0644', 'https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=800'),
              _projectCard(theme, '\u0645\u062C\u0645\u0639 \u0627\u0644\u064A\u0627\u0633\u0645\u064A\u0646', '\u0627\u0644\u0631\u064A\u0627\u0636 - \u062D\u064A \u0627\u0644\u064A\u0627\u0633\u0645\u064A\u0646', 90, '650,000 - 1,100,000 \u0631\u064A\u0627\u0644', 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800'),
              _projectCard(theme, '\u062D\u064A \u0627\u0644\u0645\u0631\u0648\u062C \u0627\u0644\u062C\u062F\u064A\u062F', '\u0627\u0644\u062F\u0645\u0627\u0645 - \u062D\u064A \u0627\u0644\u0645\u0631\u0648\u062C', 30, '500,000 - 900,000 \u0631\u064A\u0627\u0644', 'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800'),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  Widget _projectCard(ThemeData theme, String title, String location, int progress, String priceRange, String imageUrl) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            child: Stack(
              children: [
                Image.network(imageUrl, height: 160, width: double.infinity, fit: BoxFit.cover),
                Positioned(
                  top: 12, right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: progress >= 75 ? AppColors.success : (progress >= 40 ? AppColors.warning : AppColors.primary),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text('\u0024progress% \u0645\u0643\u062A\u0645\u0644', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleLarge),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Iconsax.location, size: 14, color: theme.colorScheme.onSurface.withOpacity(0.5)),
                    const SizedBox(width: 4),
                    Text(location, style: theme.textTheme.bodySmall),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: progress / 100,
                    backgroundColor: theme.colorScheme.onSurface.withOpacity(0.1),
                    valueColor: AlwaysStoppedAnimation(progress >= 75 ? AppColors.success : (progress >= 40 ? AppColors.warning : AppColors.primary)),
                    minHeight: 8,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('\u0646\u0637\u0627\u0642 \u0627\u0644\u0623\u0633\u0639\u0627\u0631', style: theme.textTheme.bodySmall),
                    Flexible(child: Text(priceRange, style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.w700, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
`, 'utf8');
console.log('CREATED: projects_screen.dart');
