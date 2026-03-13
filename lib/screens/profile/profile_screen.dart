import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';
import '../../blocs/theme/theme_cubit.dart';
import '../../blocs/locale/locale_cubit.dart';
import '../../core/localization/app_localizations.dart';
import '../../services/user_ads_service.dart';
import '../../services/user_projects_service.dart';
import '../../services/favorites_service.dart';
import 'my_ads_screen.dart';
import 'my_projects_screen.dart';
import 'favorites_screen.dart';
import 'edit_profile_screen.dart';
import '../messages/messages_screen.dart';
import '../notifications/notifications_screen.dart';
import '../admin/admin_dashboard_screen.dart';
import 'contact_us_screen.dart';
import 'subscription_plans_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  void _showLanguageDialog(BuildContext context) {
    final localeCubit = context.read<LocaleCubit>();
    final loc = AppLocalizations.of(context);
    final theme = Theme.of(context);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: theme.colorScheme.onSurface.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                loc.chooseLanguage,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 24),
              _buildLanguageOption(
                context: ctx,
                title: 'العربية',
                subtitle: 'Arabic',
                flag: '🇸🇦',
                isSelected: localeCubit.isArabic,
                onTap: () {
                  localeCubit.setArabic();
                  Navigator.pop(ctx);
                },
                theme: theme,
              ),
              const SizedBox(height: 12),
              _buildLanguageOption(
                context: ctx,
                title: 'English',
                subtitle: 'الإنجليزية',
                flag: '🇺🇸',
                isSelected: localeCubit.isEnglish,
                onTap: () {
                  localeCubit.setEnglish();
                  Navigator.pop(ctx);
                },
                theme: theme,
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLanguageOption({
    required BuildContext context,
    required String title,
    required String subtitle,
    required String flag,
    required bool isSelected,
    required VoidCallback onTap,
    required ThemeData theme,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withOpacity(0.08)
              : theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? AppColors.primary
                : theme.dividerColor.withOpacity(0.3),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Text(flag, style: const TextStyle(fontSize: 28)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: isSelected
                          ? AppColors.primary
                          : theme.colorScheme.onSurface,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: theme.colorScheme.onSurface.withOpacity(0.5),
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Container(
                width: 28,
                height: 28,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: Colors.white, size: 18),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final loc = AppLocalizations.of(context);
    final localeCubit = context.watch<LocaleCubit>();

    return Scaffold(
      body: Column(
        children: [
          // ===== TOP HEADER (FIXED) =====
          _buildTopHeader(theme),
          // ===== SCROLLABLE CONTENT =====
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  // ===== PROFILE HEADER =====
                  _buildProfileHeader(theme, isDark),
                  const SizedBox(height: 24),

                  // ===== MENU ITEMS (12 items) =====
                  _buildMenuSection(
                    context,
                    theme,
                    isDark,
                    loc.accountSection,
                    [
                      _MenuItem(
                        Iconsax.user,
                        loc.myAccount,
                        AppColors.primary,
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const EditProfileScreen(),
                            ),
                          );
                        },
                      ),
                      _MenuItem(
                        Iconsax.chart_2,
                        loc.reports,
                        const Color(0xFF8B5CF6),
                        () {},
                      ),
                      _MenuItem(
                        Iconsax.building_4,
                        loc.yourPropertyAds,
                        const Color(0xFF10B981),
                        () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const MyAdsScreen(),
                            ),
                          );
                          setState(() {});
                        },
                        badge: UserAdsService().count > 0
                            ? '${UserAdsService().count}'
                            : null,
                      ),
                      _MenuItem(
                        Iconsax.document_text,
                        loc.contracts,
                        const Color(0xFF3B82F6),
                        () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const MyProjectsScreen(),
                            ),
                          );
                          setState(() {});
                        },
                        badge: UserProjectsService().count > 0
                            ? '${UserProjectsService().count}'
                            : null,
                      ),
                      _MenuItem(
                        Iconsax.message,
                        loc.messages,
                        const Color(0xFF0EA5E9),
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const MessagesScreen(),
                            ),
                          );
                        },
                        badge: '2',
                      ),
                      _MenuItem(
                        Iconsax.notification,
                        loc.notifications,
                        const Color(0xFFF59E0B),
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const NotificationsScreen(),
                            ),
                          );
                        },
                        badge: '3',
                      ),
                      _MenuItem(
                        Iconsax.heart,
                        loc.favorites,
                        const Color(0xFFEF4444),
                        () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const FavoritesScreen(),
                            ),
                          );
                          setState(() {});
                        },
                        badge: FavoritesService().count > 0
                            ? '${FavoritesService().count}'
                            : null,
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  _buildMenuSection(
                    context,
                    theme,
                    isDark,
                    loc.managementSection,
                    [
                      _MenuItem(
                        Iconsax.chart_square,
                        loc.dashboard,
                        const Color(0xFF8B5CF6),
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const AdminDashboardScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  _buildMenuSection(
                    context,
                    theme,
                    isDark,
                    loc.subscriptionsSection,
                    [
                      _MenuItem(
                        Iconsax.crown_1,
                        loc.subscriptionPlans,
                        const Color(0xFFEAB308),
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SubscriptionPlansScreen(),
                            ),
                          );
                        },
                      ),
                      _MenuItem(
                        Iconsax.judge,
                        loc.auctionAds,
                        const Color(0xFFEF4444),
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SubscriptionPlansScreen(),
                            ),
                          );
                        },
                        trailing: loc.premiumSubscribe,
                        badge: '🔒',
                      ),
                      _MenuItem(
                        Iconsax.building_3,
                        loc.residentialProjectAds,
                        const Color(0xFF10B981),
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SubscriptionPlansScreen(),
                            ),
                          );
                        },
                        trailing: loc.premiumSubscribe,
                        badge: '🔒',
                      ),
                      _MenuItem(
                        Iconsax.flash_1,
                        loc.promoteAd,
                        const Color(0xFFEF4444),
                        () {},
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  _buildMenuSection(
                    context,
                    theme,
                    isDark,
                    loc.settingsSection,
                    [
                      _buildDarkModeToggle(context, theme, isDark),
                      _MenuItem(
                        Iconsax.language_square,
                        loc.language,
                        const Color(0xFF6366F1),
                        () {
                          _showLanguageDialog(context);
                        },
                        trailing: localeCubit.isArabic
                            ? loc.languageArabic
                            : loc.languageEnglish,
                      ),
                      _MenuItem(
                        Iconsax.setting_2,
                        loc.settings,
                        const Color(0xFF64748B),
                        () {},
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  _buildMenuSection(
                    context,
                    theme,
                    isDark,
                    loc.supportSection,
                    [
                      _MenuItem(
                        Iconsax.message_question,
                        loc.contactUs,
                        const Color(0xFF0EA5E9),
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ContactUsScreen(),
                            ),
                          );
                        },
                      ),
                      _MenuItem(
                        Iconsax.shield_tick,
                        loc.privacyPolicy,
                        const Color(0xFF14B8A6),
                        () {},
                      ),
                      _MenuItem(
                        Iconsax.document_text,
                        loc.terms,
                        const Color(0xFF78716C),
                        () {},
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // ===== LOGOUT BUTTON =====
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 30),
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Iconsax.logout, color: AppColors.error),
                      label: Text(
                        loc.logout,
                        style: const TextStyle(
                          color: AppColors.error,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                          color: AppColors.error,
                          width: 1.5,
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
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

  Widget _buildTopHeader(ThemeData theme) {
    final loc = AppLocalizations.of(context);
    return Container(
      color: theme.scaffoldBackgroundColor.withOpacity(0.75),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          MediaQuery.of(context).padding.top + 16,
          16,
          8,
        ),
        child: Row(
          children: [
            Text(
              loc.profileTitle,
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const Spacer(),
            _headerIconButton(
              theme,
              Iconsax.message,
              badge: '2',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MessagesScreen()),
              ),
            ),
            const SizedBox(width: 8),
            _headerIconButton(
              theme,
              Iconsax.notification,
              badge: '3',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotificationsScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _headerIconButton(
    ThemeData theme,
    IconData icon, {
    String? badge,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8),
              ],
            ),
            child: Icon(
              icon,
              size: 20,
              color: theme.colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
          if (badge != null)
            Positioned(
              top: 0,
              left: 0,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: AppColors.error,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  badge,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(ThemeData theme, bool isDark) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const EditProfileScreen()),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== TOP ROW: Avatar + Name + Edit =====
            Row(
              children: [
                // Avatar
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2.5),
                    color: Colors.white.withOpacity(0.2),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.network(
                    'https://i.pravatar.cc/150?img=11',
                    fit: BoxFit.cover,
                    width: 60,
                    height: 60,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Iconsax.user, color: Colors.white, size: 28),
                    loadingBuilder: (_, child, lp) => lp == null
                        ? child
                        : const Icon(
                            Iconsax.user,
                            color: Colors.white,
                            size: 28,
                          ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: const Text(
                              '\u0623\u062d\u0645\u062f \u0627\u0644\u0639\u062a\u064a\u0628\u064a',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'ahmed@aqari.com',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.75),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Iconsax.edit,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ],
            ),

            // ===== DIVIDER =====
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Container(
                height: 0.5,
                color: Colors.white.withOpacity(0.2),
              ),
            ),

            // ===== STATS ROW =====
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _statItem('12', AppLocalizations.of(context).propertyCount),
                _statDivider(),
                _statItem('48', AppLocalizations.of(context).viewsCount),
                _statDivider(),
                _statItem('4.8', AppLocalizations.of(context).rating),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _statDivider() {
    return Container(
      width: 1,
      height: 28,
      color: Colors.white.withOpacity(0.2),
    );
  }

  Widget _statItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w800,
          ),
        ),
        Text(
          label,
          style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 10),
        ),
      ],
    );
  }

  Widget _buildMenuSection(
    BuildContext context,
    ThemeData theme,
    bool isDark,
    String title,
    List<Widget> items,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.onSurface.withOpacity(0.5),
          ),
        ),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(isDark ? 0.2 : 0.04),
                blurRadius: 10,
              ),
            ],
          ),
          child: Column(
            children: List.generate(items.length, (index) {
              return Column(
                children: [
                  items[index],
                  if (index < items.length - 1)
                    Divider(
                      height: 1,
                      indent: 60,
                      color: theme.dividerColor.withOpacity(0.3),
                    ),
                ],
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildDarkModeToggle(
    BuildContext context,
    ThemeData theme,
    bool isDark,
  ) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B).withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          isDark ? Iconsax.moon5 : Iconsax.moon,
          color: const Color(0xFF1E293B),
          size: 20,
        ),
      ),
      title: Text(
        AppLocalizations.of(context).darkMode,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
      ),
      trailing: Switch.adaptive(
        value: isDark,
        onChanged: (_) => context.read<ThemeCubit>().toggleTheme(),
        activeColor: AppColors.primary,
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final Function() onTap;
  final String? badge;
  final String? trailing;

  const _MenuItem(
    this.icon,
    this.title,
    this.color,
    this.onTap, {
    this.badge,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (badge != null)
            badge == '🔒'
                ? Icon(
                    Iconsax.lock,
                    size: 16,
                    color: theme.colorScheme.onSurface.withOpacity(0.35),
                  )
                : Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.error,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      badge!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
          if (trailing != null)
            Text(
              trailing!,
              style: TextStyle(
                color: theme.colorScheme.onSurface.withOpacity(0.5),
                fontSize: 12,
              ),
            ),
          const SizedBox(width: 4),
          Icon(
            Icons.arrow_forward_ios,
            size: 14,
            color: theme.colorScheme.onSurface.withOpacity(0.3),
          ),
        ],
      ),
    );
  }
}
