import 'package:evently2/l10n/app_localizations.dart';
import 'package:evently2/features/providers/auth_provider.dart';
import 'package:evently2/features/providers/lang_provider.dart';
import 'package:evently2/features/providers/theme_provider.dart';
import 'package:evently2/features/ui/main_layout/tabs/profile/widgets/profile_picture.dart';
import 'package:evently2/features/ui/main_layout/tabs/profile/widgets/selection_sheet.dart';
import 'package:evently2/features/ui/main_layout/tabs/profile/widgets/setting_tile.dart';
import 'package:evently2/core/utils/app_colors.dart';
import 'package:evently2/core/utils/app_radius.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  Future<void> _pickLanguage() async {
    final l10n = AppLocalizations.of(context)!;
    final languageProvider = context.read<LangProvider>();

    final choice = await showSelectionSheet(
      context: context,
      title: l10n.language,
      options: [l10n.english, l10n.arabic],
      selected: languageProvider.isArabic ? l10n.arabic : l10n.english,
    );

    if (choice == null || !mounted) return;
    languageProvider.setLang(choice == l10n.arabic ? "ar" : "en");
  }

  Future<void> _pickTheme() async {
    final l10n = AppLocalizations.of(context)!;
    final themeProvider = context.read<ThemeProvider>();

    final choice = await showSelectionSheet(
      context: context,
      title: l10n.theme,
      options: [l10n.light, l10n.dark],
      selected: themeProvider.isDarkMode ? l10n.dark : l10n.light,
    );

    if (choice == null || !mounted) return;
    themeProvider.setTheme(choice == l10n.dark ? ThemeMode.dark : ThemeMode.light);
  }

  Future<void> _logout() async {
    await context.read<AuthProvider>().logout();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final languageProvider = context.watch<LangProvider>();
    final themeProvider = context.watch<ThemeProvider>();
    final user = context.watch<AuthProvider>().currentUser;

    return Column(
      children: [
        _ProfileHeader(
          userName: user?.name.isNotEmpty == true ? user!.name : "—",
          email: user?.email ?? "",
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SettingTile(
                  label: l10n.language,
                  value: languageProvider.isArabic ? l10n.arabic : l10n.english,
                  onTap: _pickLanguage,
                ),
                const SizedBox(height: 16),
                SettingTile(
                  label: l10n.theme,
                  value: themeProvider.isDarkMode ? l10n.dark : l10n.light,
                  onTap: _pickTheme,
                ),
                const Spacer(),
                _LogoutButton(label: l10n.logout, onTap: _logout),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.userName, required this.email});

  final String userName;
  final String email;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.colorScheme.primary,
        borderRadius: const BorderRadiusDirectional.only(
          bottomStart: Radius.circular(64),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(
          top: 55,
          left: 16,
          right: 16,
          bottom: 15,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const ProfilePicture(),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    userName,
                    style: theme.textTheme.headlineLarge!.copyWith(
                      color: theme.colorScheme.onSecondary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    email,
                    style: theme.textTheme.bodyLarge!.copyWith(
                      color: theme.colorScheme.onSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LogoutButton extends StatelessWidget {
  const _LogoutButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: const Color(0xFFFF5659),
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const Icon(Icons.logout, color: AppColors.white),
              const SizedBox(width: 8),
              Text(
                label,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: AppColors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
