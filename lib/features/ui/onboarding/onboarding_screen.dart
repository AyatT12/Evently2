import 'package:evently2/core/utils/app_assets.dart';
import 'package:evently2/core/utils/app_routes.dart';
import 'package:evently2/features/providers/lang_provider.dart';
import 'package:evently2/features/providers/theme_provider.dart';
import 'package:evently2/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final langProvider = context.watch<LangProvider>();
    final themeProvider = context.watch<ThemeProvider>();

    final List<_OnboardingItem> items = [
      _OnboardingItem(
        title: l10n.onboardingTitle1,
        description: l10n.onboardingDesc1,
        imageLight: Assets.onboarding1,
        imageDark: Assets.onboarding1Dark,
      ),
      _OnboardingItem(
        title: l10n.onboardingTitle2,
        description: l10n.onboardingDesc2,
        imageLight: Assets.onboarding2,
        imageDark: Assets.onboarding2Dark,
      ),
      _OnboardingItem(
        title: l10n.onboardingTitle3,
        description: l10n.onboardingDesc3,
        imageLight: Assets.onboarding3,
        imageDark: Assets.onboarding3Dark,
      ),
      _OnboardingItem(
        title: l10n.onboardingTitle4,
        description: l10n.onboardingDesc4,
        imageLight: Assets.onboarding4,
        imageDark: Assets.onboarding4Dark,
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _currentPage > 0
                      ? IconButton(
                          onPressed: () {
                            _pageController.previousPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          },
                          icon: Icon(
                            Icons.arrow_back,
                            color: theme.primaryColor,
                          ),
                        )
                      : const SizedBox(width: 48),
                  Image.asset(
                    isDark
                        ? Assets.imagesEventlyTitleDark
                        : Assets.imagesEventlyTitleLight,
                    width: 120,
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(
                        context,
                        AppRoutes.authGate,
                      );
                    },
                    child: Text(
                      l10n.skip,
                      style: TextStyle(color: theme.primaryColor),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Column(
                        children: [
                          const SizedBox(height: 24),
                          Image.asset(
                            isDark
                                ? items[index].imageDark
                                : items[index].imageLight,
                            width: double.infinity,
                            fit: BoxFit.contain,
                          ),
                          const SizedBox(height: 24),
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: Text(
                              items[index].title,
                              style: theme.textTheme.headlineSmall?.copyWith(
                                color: isDark ? Colors.white : Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            items[index].description,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: Colors.grey,
                            ),
                          ),
                          if (index == 0) ...[
                            const SizedBox(height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  l10n.language,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    color: isDark ? Colors.white : Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? const Color(0xFF001440)
                                        : Colors.grey[200],
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    children: [
                                      _ToggleItem(
                                        text: "English",
                                        isSelected: !langProvider.isArabic,
                                        onTap: () => langProvider.setLang("en"),
                                      ),
                                      const SizedBox(width: 8),
                                      _ToggleItem(
                                        text: "Arabic",
                                        isSelected: langProvider.isArabic,
                                        onTap: () => langProvider.setLang("ar"),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  l10n.theme,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    color: isDark ? Colors.white : Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? const Color(0xFF001440)
                                        : Colors.grey[200],
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    children: [
                                      _ToggleItem(
                                        icon: Icons.wb_sunny_outlined,
                                        isSelected: !themeProvider.isDarkMode,
                                        onTap: () => themeProvider.setTheme(
                                          ThemeMode.light,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      _ToggleItem(
                                        icon: Icons.nightlight_round,
                                        isSelected: themeProvider.isDarkMode,
                                        onTap: () => themeProvider.setTheme(
                                          ThemeMode.dark,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    if (_currentPage < items.length - 1) {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    } else {
                      Navigator.pushReplacementNamed(
                        context,
                        AppRoutes.authGate,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    _currentPage == 0
                        ? l10n.letsStart
                        : (_currentPage == items.length - 1
                              ? l10n.getStarted
                              : l10n.next),
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ToggleItem extends StatelessWidget {
  final String? text;
  final IconData? icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _ToggleItem({
    this.text,
    this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? theme.primaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: text != null
            ? Text(
                text!,
                style: TextStyle(
                  color: isSelected ? Colors.white : theme.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              )
            : Icon(icon, color: isSelected ? Colors.white : theme.primaryColor),
      ),
    );
  }
}

class _OnboardingItem {
  final String title;
  final String description;
  final String imageLight;
  final String imageDark;

  _OnboardingItem({
    required this.title,
    required this.description,
    required this.imageLight,
    required this.imageDark,
  });
}
