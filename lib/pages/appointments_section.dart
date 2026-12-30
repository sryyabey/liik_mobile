import '../widgets/studio_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:liik_mobile/l10n/app_localizations.dart';

import '../widgets/main_nav.dart';
import '../widgets/studio_page.dart';
import 'appointments.dart';
import 'calendar.dart';

/// Keeps list filters and the displayed calendar week when switching views.
class AppointmentsSection extends StatefulWidget {
  const AppointmentsSection({
    super.key,
    this.showBottomNav = true,
    this.autoShowQuick = false,
  });

  final bool showBottomNav;
  final bool autoShowQuick;

  @override
  State<AppointmentsSection> createState() => _AppointmentsSectionState();
}

class _AppointmentsSectionState extends State<AppointmentsSection> {
  bool _calendarSelected = false;
  bool _calendarOpened = false;

  void _selectCalendar(bool selected) {
    if (_calendarSelected == selected) return;
    setState(() {
      _calendarSelected = selected;
      _calendarOpened = _calendarOpened || selected;
    });
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final tabs = StudioSectionTabs(
      labels: (loc.appointmentsListTab, loc.dashboardCalendar),
      icons: (Icons.list_rounded, Icons.calendar_month_outlined),
      selectedIndex: _calendarSelected ? 1 : 0,
      onSelected: (index) => _selectCalendar(index == 1),
    );

    return StudioScaffold(
      navigationIndex: 1,
      backgroundColor: StudioPageStyle.background,
      body: IndexedStack(
        index: _calendarSelected ? 1 : 0,
        sizing: StackFit.expand,
        children: [
          AppointmentsPage(
            showBottomNav: false,
            autoShowQuick: widget.autoShowQuick,
            sectionTabs: tabs,
            sectionActive: !_calendarSelected,
          ),
          if (_calendarOpened)
            CalendarPage(
              showBottomNav: false,
              sectionTabs: tabs,
              sectionActive: _calendarSelected,
            ),
        ],
      ),
      bottomNavigationBar:
          widget.showBottomNav ? const MainNavBar(currentIndex: 1) : null,
    );
  }
}
