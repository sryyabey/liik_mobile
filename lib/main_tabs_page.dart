import 'widgets/studio_navigation.dart';
import 'package:flutter/material.dart';

import 'dashboard_page.dart';
import 'pages/appointments_section.dart';
import 'pages/customers.dart';
import 'widgets/main_nav.dart';

class MainTabsPage extends StatefulWidget {
  final int initialIndex;

  const MainTabsPage({super.key, this.initialIndex = 0});

  @override
  State<MainTabsPage> createState() => _MainTabsPageState();
}

class _MainTabsPageState extends State<MainTabsPage> {
  late final PageController _pageController;
  late int _currentIndex;
  StudioNavigationController? _navigation;
  Route<dynamic>? _rootRoute;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _navigation = StudioNavigationHost.maybeOf(context);
    _rootRoute = ModalRoute.of(context);
    if (_rootRoute != null) _navigation?.attach(_rootRoute!, _onNavTap);
  }

  final List<Widget?> _pages = List.filled(3, null);

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex < 0
        ? 0
        : (widget.initialIndex > 2 ? 2 : widget.initialIndex);
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _navigation?.detach(_rootRoute);
    _pageController.dispose();
    super.dispose();
  }

  Widget _buildPage(int index) {
    final existing = _pages[index];
    if (existing != null) return existing;

    late final Widget page;
    switch (index) {
      case 0:
        page = DashboardPage(
          showBottomNav: false,
          onTabSelected: _onNavTap,
        );
        break;
      case 1:
        page = const AppointmentsSection(showBottomNav: false);
        break;
      case 2:
      default:
        page = const CustomersPage();
        break;
    }

    _pages[index] = page;
    return page;
  }

  void _onNavTap(int index) {
    if (index == _currentIndex) return;
    setState(() {
      _currentIndex = index;
    });
    if (MediaQuery.disableAnimationsOf(context)) {
      _pageController.jumpToPage(index);
      return;
    }
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  void _onPageChanged(int index) {
    if (_currentIndex == index) return;
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StudioNavigationPlacement(
          child: PageView.builder(
        controller: _pageController,
        onPageChanged: _onPageChanged,
        itemCount: 3,
        physics:
            _currentIndex == 1 ? const NeverScrollableScrollPhysics() : null,
        itemBuilder: (context, index) => TickerMode(
            enabled: index == _currentIndex,
            child: _RetainedStudioTab(child: _buildPage(index))),
      )),
      bottomNavigationBar: MainNavBar(
        currentIndex: _currentIndex,
        onIndexSelected: _onNavTap,
      ),
    );
  }
}

class _RetainedStudioTab extends StatefulWidget {
  final Widget child;
  const _RetainedStudioTab({required this.child});
  @override
  State<_RetainedStudioTab> createState() => _RetainedStudioTabState();
}

class _RetainedStudioTabState extends State<_RetainedStudioTab>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}
