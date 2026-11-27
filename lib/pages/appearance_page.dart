import 'package:flutter/material.dart';
import 'package:liik_mobile/l10n/app_localizations.dart';

import '../widgets/studio_page.dart';
import 'my_links.dart';
import 'themes.dart';

class AppearancePage extends StatefulWidget {
  const AppearancePage({super.key});

  @override
  State<AppearancePage> createState() => _AppearancePageState();
}

class _AppearancePageState extends State<AppearancePage> {
  int _selected = 0;
  bool _themesOpened = false;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final tabs = StudioSectionTabs(
      labels: (loc.myLinks, loc.themes),
      icons: (Icons.link_rounded, Icons.palette_outlined),
      selectedIndex: _selected,
      onSelected: (index) {
        if (_selected == index) return;
        setState(() {
          _selected = index;
          _themesOpened = _themesOpened || index == 1;
        });
      },
    );

    return IndexedStack(
      index: _selected,
      sizing: StackFit.expand,
      children: [
        MyLinksPage(sectionTabs: tabs),
        if (_themesOpened)
          ThemesPage(sectionTabs: tabs, sectionActive: _selected == 1),
      ],
    );
  }
}
