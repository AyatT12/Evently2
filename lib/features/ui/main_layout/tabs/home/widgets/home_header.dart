import 'package:evently2/features/models/event_type.dart';
import 'package:evently2/features/providers/auth_provider.dart';
import 'package:evently2/features/providers/lang_provider.dart';
import 'package:evently2/features/providers/theme_provider.dart';
import 'package:evently2/features/ui/main_layout/tabs/home/widgets/app_bar_title.dart';
import 'package:evently2/core/utils/app_theme.dart';
import 'package:evently2/core/utils/brand_bar_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.categories,
    this.location = "Cairo , Egypt",
  });

  final List<EventType> categories;
  final String location;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brandBarTheme = BrandBarTheme.of(context);
    final activeUserName =
        context.watch<AuthProvider>().currentUser?.name ?? "";
    final languageProvider = context.watch<LangProvider>();
    final themeProvider = context.watch<ThemeProvider>();

    final selectedLanguageValue = languageProvider.isArabic ? "AR" : "EN";

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: brandBarTheme.background,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: AppBarTitle(userName: activeUserName)),

                _SettingChip(
                  icon: themeProvider.isDarkMode
                      ? Icons.dark_mode_outlined
                      : Icons.light_mode_rounded,
                  textColor: theme.colorScheme.primary,
                  borderColor: Colors.transparent,
                ),
                const SizedBox(width: 10),

                _LanguageChip(
                  value: selectedLanguageValue,
                  backgroundColor: theme.colorScheme.primary,
                  textColor: Colors.white,
                  borderColor: theme.colorScheme.primary,
                ),
              ],
            ),
            const SizedBox(height: 16),
            TabBar(
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              padding: EdgeInsets.zero,
              labelPadding: const EdgeInsets.only(right: 10, left: 10),
              indicator: BoxDecoration(
                color: BrandBarTheme.of(context).chipFill,
                borderRadius: BorderRadius.circular(15),
              ),

              tabs: [
                for (final category in categories)
                  _CategoryTab(category: category),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryTab extends StatelessWidget {
  const _CategoryTab({required this.category});

  final EventType category;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brandTheme = BrandBarTheme.of(context);

    return Tab(
      height: 40,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppTheme.chipRadius),
          border: Border.all(color: brandTheme.chipBorder),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FaIcon(category.icon, size: 20),
            const SizedBox(width: 8),
            Text(category.name),
          ],
        ),
      ),
    );
  }
}

class _LanguageChip extends StatelessWidget {
  const _LanguageChip({
    required this.value,
    required this.textColor,
    required this.borderColor,
    this.backgroundColor,
  });

  final String value;
  final Color textColor;
  final Color borderColor;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Text(
        value,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: textColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _SettingChip extends StatelessWidget {
  const _SettingChip({
    required this.icon,
    required this.textColor,
    required this.borderColor,
  });

  final IconData icon;
  final Color textColor;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Icon(icon, size: 25, color: textColor),
    );
  }
}
