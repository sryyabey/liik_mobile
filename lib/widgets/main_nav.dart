import 'studio_navigation.dart';
import 'package:flutter/material.dart';

import '../main_tabs_page.dart';
import 'studio_page.dart';
import 'package:liik_mobile/l10n/app_localizations.dart';

class MainNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>? onIndexSelected;
  final bool allowReselectCurrent;

  const MainNavBar({
    super.key,
    required this.currentIndex,
    this.onIndexSelected,
    this.allowReselectCurrent = false,
  });

  void _onTap(BuildContext context, int index) {
    if (index == currentIndex && !allowReselectCurrent) return;
    if (ModalRoute.of(context)?.popDisposition == RoutePopDisposition.doNotPop)
      return;
    Feedback.forTap(context);
    if (onIndexSelected != null) {
      onIndexSelected!(index);
      return;
    }
    if (StudioNavigationHost.maybeOf(context)?.selectTab(context, index) ==
        true) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => MainTabsPage(initialIndex: index)),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: StudioPageStyle.border)),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 1),
        child: NavigationBarTheme(
          data: NavigationBarThemeData(
            backgroundColor: StudioPageStyle.surface,
            indicatorColor: StudioPageStyle.primary,
            indicatorShape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(11)),
            labelTextStyle: WidgetStateProperty.resolveWith((states) =>
                TextStyle(
                    color: states.contains(WidgetState.selected)
                        ? StudioPageStyle.deep
                        : StudioPageStyle.secondary,
                    fontSize: 10,
                    fontWeight: FontWeight.w600)),
            iconTheme: WidgetStateProperty.resolveWith((states) =>
                IconThemeData(
                    color: states.contains(WidgetState.selected)
                        ? StudioPageStyle.onPrimary
                        : StudioPageStyle.secondary,
                    size: 23)),
          ),
          child: NavigationBar(
            elevation: 0,
            selectedIndex: currentIndex,
            onDestinationSelected: (index) => _onTap(context, index),
            labelBehavior: MediaQuery.textScalerOf(context).scale(10) > 13
                ? NavigationDestinationLabelBehavior.onlyShowSelected
                : NavigationDestinationLabelBehavior.alwaysShow,
            destinations: [
              NavigationDestination(
                  icon: const Icon(Icons.home_outlined),
                  selectedIcon: const Icon(Icons.home_rounded),
                  label: loc.dashboardHome),
              NavigationDestination(
                  icon: const Icon(Icons.event_note_outlined),
                  selectedIcon: const Icon(Icons.event_note_rounded),
                  label: loc.appointmentsTitle),
              NavigationDestination(
                  icon: const Icon(Icons.people_outline_rounded),
                  selectedIcon: const Icon(Icons.people_rounded),
                  label: loc.customersTitle),
            ],
          ),
        ),
      ),
    );
  }
}
