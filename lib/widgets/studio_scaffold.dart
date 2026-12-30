import 'package:flutter/material.dart';
import 'main_nav.dart';
import 'studio_navigation.dart';
import 'studio_page.dart';

/// Shared shell for every signed-in screen. Existing action/save bars remain
/// above navigation; nested sections defer navigation to their parent shell.
class StudioScaffold extends StatelessWidget {
  final PreferredSizeWidget? appBar;
  final Widget? body;
  final Widget? bottomNavigationBar;
  final Widget? drawer;
  final Widget? endDrawer;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final Color? backgroundColor;
  final bool? resizeToAvoidBottomInset;
  final bool extendBody;
  final bool extendBodyBehindAppBar;
  final int navigationIndex;

  const StudioScaffold(
      {super.key,
      this.appBar,
      this.body,
      this.bottomNavigationBar,
      this.drawer,
      this.endDrawer,
      this.floatingActionButton,
      this.floatingActionButtonLocation,
      this.backgroundColor,
      this.resizeToAvoidBottomInset,
      this.extendBody = false,
      this.extendBodyBehindAppBar = false,
      this.navigationIndex = 0});

  @override
  Widget build(BuildContext context) {
    final hosted = StudioNavigationPlacement.isHosted(context);
    final oldNavigation = bottomNavigationBar is MainNavBar;
    final actionBar = oldNavigation ? null : bottomNavigationBar;
    final navigation = hosted
        ? null
        : oldNavigation
            ? bottomNavigationBar
            : MainNavBar(
                currentIndex: navigationIndex, allowReselectCurrent: true);
    return Scaffold(
      appBar: appBar,
      body: StudioNavigationPlacement(child: body ?? const SizedBox.shrink()),
      drawer: drawer,
      endDrawer: endDrawer,
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: floatingActionButtonLocation,
      backgroundColor: backgroundColor ?? StudioPageStyle.background,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      extendBody: extendBody,
      extendBodyBehindAppBar: extendBodyBehindAppBar,
      bottomNavigationBar: actionBar == null
          ? navigation
          : Column(mainAxisSize: MainAxisSize.min, children: [
              MediaQuery.removePadding(
                  context: context, removeBottom: true, child: actionBar),
              if (navigation != null) navigation,
            ]),
    );
  }
}
