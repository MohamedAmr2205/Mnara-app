import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:assistant/core/design/widgets/app_nav_bar.dart';
import 'package:assistant/features/groups/groups_screen.dart';
import 'package:assistant/features/history/history_screen.dart';
import 'package:assistant/features/search/search_screen.dart';
import 'package:assistant/features/settings/settings_screen.dart';

/// Shell for the four main tabs with the persistent bottom navigation bar.
class TabsScaffold extends StatelessWidget {
  /// Creates the shell around the active tab's navigator.
  const TabsScaffold({super.key, required this.currentIndex});

  /// Selected tab: groups, search, history, or settings.
  final int currentIndex;

  static const _locations = ['/groups', '/search', '/history', '/settings'];

  Widget get _activeTab => switch (currentIndex) {
    0 => const GroupsScreen(),
    1 => const SearchScreen(),
    2 => const HistoryScreen(),
    _ => const SettingsScreen(),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _activeTab,
      bottomNavigationBar: AppNavBar(
        currentIndex: currentIndex,
        onTap: (index) => context.go(_locations[index]),
      ),
    );
  }
}
