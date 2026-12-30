import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'studio_page.dart';

/// Decorative traffic, deliberately independent of business data.
class DashboardDataFlow extends StatefulWidget {
  const DashboardDataFlow({super.key});
  @override
  State<DashboardDataFlow> createState() => _DashboardDataFlowState();
}

class _DashboardDataFlowState extends State<DashboardDataFlow>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late final AnimationController _flow =
      AnimationController(vsync: this, duration: const Duration(seconds: 12));
  bool _foreground = true;
  bool _enabled = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _foreground = WidgetsBinding.instance.lifecycleState == null ||
        WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _enabled = TickerMode.of(context) &&
        !MediaQuery.disableAnimationsOf(context) &&
        (ModalRoute.of(context)?.isCurrent ?? true);
    _sync();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _foreground = state == AppLifecycleState.resumed;
    _sync();
  }

  void _sync() {
    if (_foreground && _enabled) {
      if (!_flow.isAnimating) _flow.repeat();
    } else {
      _flow.stop();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _flow.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
      child: IgnorePointer(
          child: RepaintBoundary(
              child: CustomPaint(painter: _DataFlowPainter(_flow)))));
}

class _DataFlowPainter extends CustomPainter {
  final Animation<double> phase;
  _DataFlowPainter(this.phase) : super(repaint: phase);

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    // Confine the effect to the greeting, above interactive cards.
    canvas.save();
    canvas.clipRect(Rect.fromLTWH(0, 0, size.width, math.min(92, size.height)));
    for (var i = 0; i < 3; i++) {
      final y = 10.0 + i * 29;
      final path = Path()
        ..moveTo(size.width * .4, y)
        ..lineTo(size.width * .67, y)
        ..lineTo(size.width * .73, y + 12)
        ..lineTo(size.width, y + 12);
      canvas.drawPath(
          path,
          Paint()
            ..color = StudioPageStyle.primary.withValues(alpha: .07)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1);
      final metric = path.computeMetrics().first;
      final position = (phase.value + i / 3) % 1;
      final tangent = metric.getTangentForOffset(metric.length * position);
      if (tangent == null) continue;
      final opacity = math.sin(position * math.pi) * .35;
      canvas.drawCircle(
          tangent.position,
          6,
          Paint()
            ..color = StudioPageStyle.primary.withValues(alpha: opacity * .12));
      canvas.drawCircle(tangent.position, 1.5,
          Paint()..color = StudioPageStyle.primary.withValues(alpha: opacity));
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_DataFlowPainter old) => old.phase != phase;
}

/// Keep InkWell responsible for activation, focus, semantics and splash.
class DashboardPress extends StatefulWidget {
  final Widget child;
  const DashboardPress({super.key, required this.child});
  @override
  State<DashboardPress> createState() => _DashboardPressState();
}

class _DashboardPressState extends State<DashboardPress> {
  bool _pressed = false;
  @override
  Widget build(BuildContext context) => Listener(
      onPointerDown: (_) => setState(() => _pressed = true),
      onPointerUp: (_) => setState(() => _pressed = false),
      onPointerCancel: (_) => setState(() => _pressed = false),
      child: AnimatedScale(
          scale: _pressed && !MediaQuery.disableAnimationsOf(context) ? .98 : 1,
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : const Duration(milliseconds: 120),
          curve: Curves.easeOutCubic,
          child: widget.child));
}
