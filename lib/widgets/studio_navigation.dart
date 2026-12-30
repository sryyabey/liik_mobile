import 'package:flutter/material.dart';

/// Lives above the app Navigator, so pushed screens can return to the existing
/// tab shell instead of constructing another copy and losing its state.
class StudioNavigationHost extends StatefulWidget {
  final Widget child;
  const StudioNavigationHost({super.key, required this.child});

  static StudioNavigationController? maybeOf(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<_StudioNavigationInherited>()
      ?.controller;

  @override
  State<StudioNavigationHost> createState() => _StudioNavigationHostState();
}

class _StudioNavigationHostState extends State<StudioNavigationHost> {
  final controller = StudioNavigationController();

  @override
  Widget build(BuildContext context) =>
      _StudioNavigationInherited(controller: controller, child: widget.child);
}

class _StudioNavigationInherited extends InheritedWidget {
  final StudioNavigationController controller;
  const _StudioNavigationInherited(
      {required this.controller, required super.child});
  @override
  bool updateShouldNotify(_StudioNavigationInherited old) =>
      controller != old.controller;
}

class StudioNavigationController {
  Route<dynamic>? _root;
  ValueChanged<int>? _select;

  void attach(Route<dynamic> route, ValueChanged<int> select) {
    _root = route;
    _select = select;
  }

  void detach(Route<dynamic>? route) {
    if (_root == route) {
      _root = null;
      _select = null;
    }
  }

  bool selectTab(BuildContext context, int index) {
    final root = _root;
    final select = _select;
    if (root == null || !root.isActive || select == null) return false;
    Navigator.of(context).popUntil((route) => route == root);
    select(index);
    return true;
  }
}

/// Marks bodies already served by a parent tab bar. This prevents duplicate
/// navigation in Appearance, List/Calendar, and other nested scaffolds.
class StudioNavigationPlacement extends InheritedWidget {
  const StudioNavigationPlacement({super.key, required super.child});
  static bool isHosted(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<StudioNavigationPlacement>() !=
      null;
  @override
  bool updateShouldNotify(StudioNavigationPlacement old) => false;
}
