import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/state/layout_mode_provider.dart';
import '../../core/theme/app_colors.dart';

// Placeholders — serão substituídos nas Fases 5-8
import '../../features/feed/instagram/instagram_feed_screen.dart';
import '../../features/feed/tiktok/tiktok_feed_screen.dart';
import '../../features/search/instagram/instagram_search_screen.dart';
import '../../features/search/tiktok/tiktok_search_screen.dart';
import '../../features/profile/instagram/instagram_profile_screen.dart';
import '../../features/profile/tiktok/tiktok_profile_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;

  // Telas por modo — a aba ativa é preservada na troca
  final _instagramScreens = const [
    InstagramFeedScreen(),
    InstagramSearchScreen(),
    InstagramProfileScreen(),
  ];

  final _tiktokScreens = const [
    TikTokFeedScreen(),
    TikTokSearchScreen(),
    TikTokProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final layoutProvider = context.watch<LayoutModeProvider>();
    final isInstagram = layoutProvider.isInstagram;

    final screens = isInstagram ? _instagramScreens : _tiktokScreens;

    return Scaffold(
      // Cada tela tem seu próprio AppBar — o shell só provê a estrutura
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: isInstagram
          ? _InstagramNav(
              currentIndex: _currentIndex,
              onTap: (i) => setState(() => _currentIndex = i),
            )
          : _TikTokNav(
              currentIndex: _currentIndex,
              onTap: (i) => setState(() => _currentIndex = i),
            ),
    );
  }
}

// ---------------------------------------------------------------------------
// Nav bar — Modo Instagram
// ---------------------------------------------------------------------------

class _InstagramNav extends StatelessWidget {
  const _InstagramNav({
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: InstagramColors.navBackground,
        border: Border(
          top: BorderSide(color: InstagramColors.navBorder, width: 0.5),
        ),
      ),
      child: SafeArea(
        child: SizedBox(
          height: 48,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navIcon(
                icon: currentIndex == 0 ? Icons.home : Icons.home_outlined,
                selected: currentIndex == 0,
                onTap: () => onTap(0),
                color: InstagramColors.iconDefault,
              ),
              _navIcon(
                icon: currentIndex == 1
                    ? Icons.search
                    : Icons.search_outlined,
                selected: currentIndex == 1,
                onTap: () => onTap(1),
                color: InstagramColors.iconDefault,
              ),
              _navIcon(
                icon: currentIndex == 2
                    ? Icons.person
                    : Icons.person_outline,
                selected: currentIndex == 2,
                onTap: () => onTap(2),
                color: InstagramColors.iconDefault,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navIcon({
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
    required Color color,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Icon(
          icon,
          size: 26,
          color: color,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Nav bar — Modo TikTok
// ---------------------------------------------------------------------------

class _TikTokNav extends StatelessWidget {
  const _TikTokNav({
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: TikTokColors.navBackground,
        border: Border(
          top: BorderSide(color: TikTokColors.navBorder, width: 0.5),
        ),
      ),
      child: SafeArea(
        child: SizedBox(
          height: 52,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(
                icon: currentIndex == 0 ? Icons.home : Icons.home_outlined,
                label: 'Início',
                selected: currentIndex == 0,
                onTap: () => onTap(0),
              ),
              _navItem(
                icon: currentIndex == 1
                    ? Icons.explore
                    : Icons.explore_outlined,
                label: 'Explorar',
                selected: currentIndex == 1,
                onTap: () => onTap(1),
              ),
              _navItem(
                icon: currentIndex == 2
                    ? Icons.person
                    : Icons.person_outline,
                label: 'Perfil',
                selected: currentIndex == 2,
                onTap: () => onTap(2),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem({
    required IconData icon,
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    final color = selected
        ? TikTokColors.textPrimary
        : TikTokColors.textSecondary;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 24, color: color),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
