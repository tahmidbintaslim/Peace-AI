import 'package:flutter/material.dart';
import 'bookmarks_screen.dart';
import 'chat_screen.dart';
import 'settings_screen.dart';
import '../services/language_service.dart';

/// The three top-level screens behind a bottom tab bar.
class HomeShell extends StatefulWidget {
  /// A question passed in the link (`?q=`), asked at once.
  final String? initialQuery;

  const HomeShell({super.key, this.initialQuery});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final rule = Theme.of(context).colorScheme.outlineVariant;
    return Scaffold(
      // The chat keeps its messages while another tab is open. Bookmarks are
      // built only while shown, so the list is read again on every visit.
      body: IndexedStack(
        index: _index,
        children: [
          ChatScreen(initialQuery: widget.initialQuery),
          _index == 1 ? const BookmarksScreen() : const SizedBox.shrink(),
          const SettingsScreen(),
        ],
      ),
      bottomNavigationBar: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(border: Border(top: BorderSide(color: rule))),
        child: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (index) => setState(() => _index = index),
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.chat_bubble_outline_rounded),
              label: context.tr('খুঁজুন', 'Ask'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.bookmark_border_rounded),
              label: context.tr('সংরক্ষিত', 'Saved'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.settings_outlined),
              label: context.tr('সেটিংস', 'Settings'),
            ),
          ],
        ),
      ),
    );
  }
}
