import 'package:evently2/features/ui/main_layout/tabs/favourite/screens/favourite_tab.dart';
import 'package:evently2/features/ui/main_layout/tabs/home/screens/home_tab.dart';
import 'package:evently2/features/ui/main_layout/tabs/profile/screens/profile_tab.dart';
import 'package:evently2/core/utils/app_assets.dart';
import 'package:evently2/core/utils/app_routes.dart';
import 'package:evently2/core/utils/brand_bar_theme.dart';
import 'package:evently2/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import 'tabs/map/screens/map_tab.dart';

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int currentIndex = 0;

  final List<Widget> tabs = [HomeTab(), MapTab(), FavouriteTab(), ProfileTab()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabs[currentIndex],

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).pushNamed(AppRoutes.addEvent),
        child: const Icon(Icons.add, size: 30),
      ),
      bottomNavigationBar: _BottomNav(
        currentIndex: currentIndex,
        onTap: (index) => setState(() => currentIndex = index),
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav({required this.currentIndex, required this.onTap});

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BottomAppBar(
      color: BrandBarTheme.of(context).background,
      shape: const CircularNotchedRectangle(),
      notchMargin: 0,
      padding: EdgeInsets.zero,
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTap,
        type: BottomNavigationBarType.fixed,

        backgroundColor: Colors.transparent,
        elevation: 0,
        selectedFontSize: 15,
        unselectedFontSize: 12,

        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w700),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500),
        items: [
          BottomNavigationBarItem(
            icon: const ImageIcon(AssetImage(Assets.imagesHome)),
            activeIcon: const ImageIcon(AssetImage(Assets.imagesHomeSelected)),
            label: l10n.home,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.map_outlined),
            activeIcon: const Icon(Icons.map),
            label: l10n.map,
          ),
          BottomNavigationBarItem(
            icon: const ImageIcon(AssetImage(Assets.imagesFavourite)),
            activeIcon: const ImageIcon(
              AssetImage(Assets.imagesFavouriteSelected),
            ),
            label: l10n.love,
          ),
          BottomNavigationBarItem(
            icon: const ImageIcon(AssetImage(Assets.imagesProfile)),
            activeIcon: const ImageIcon(
              AssetImage(Assets.imagesProfileSelected),
            ),
            label: l10n.profile,
          ),
        ],
      ),
    );
  }
}
