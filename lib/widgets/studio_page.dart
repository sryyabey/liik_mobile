import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Shared palette and layout for Studio screens.
class StudioPageStyle {
  static const background = Color(0xFF0B0D12);
  static const ink = Color(0xFFF4F7FC);
  static const secondary = Color(0xFF9AA7BC);
  static const primary = Color(0xFF648BFF);
  static const border = Color(0xFF283040);
  static const surface = Color(0xFF141821);
  static const soft = Color(0xFF1C2230);
  static const mint = Color(0xFF202D4B);
  static const deep = Color(0xFFA8BEFF);
  static const onPrimary = Color(0xFF081024);
  static const success = Color(0xFF54D6B0);
  static const successSoft = Color(0xFF17332F);
  static const danger = Color(0xFFFFAAA5);
  static const dangerSoft = Color(0xFF341F2A);
  static const warning = Color(0xFFF1CA83);
  static const warningSoft = Color(0xFF30291C);
  static const input = Color(0xFF10151E);
  static const cardCorners = BorderRadius.all(Radius.circular(18));
  static const serif = ['SF Pro Display', 'Roboto', 'sans-serif'];
  static const radius = 16.0;
  static const gutter = 16.0;

  static ThemeData get theme {
    const scheme = ColorScheme.dark(
      primary: primary,
      onPrimary: onPrimary,
      secondary: success,
      onSecondary: onPrimary,
      surface: surface,
      onSurface: ink,
      error: danger,
      onError: onPrimary,
      outline: border,
      surfaceContainerHighest: soft,
    );
    final shape =
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(12));
    final base = ThemeData(
        useMaterial3: true,
        colorScheme: scheme,
        scaffoldBackgroundColor: background);
    return base.copyWith(
      textTheme: base.textTheme.apply(bodyColor: ink, displayColor: ink),
      dividerColor: border,
      appBarTheme: const AppBarTheme(
          backgroundColor: background,
          foregroundColor: ink,
          elevation: 0,
          scrolledUnderElevation: 0,
          systemOverlayStyle: SystemUiOverlayStyle.light),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: input,
        labelStyle: const TextStyle(color: secondary),
        hintStyle: const TextStyle(color: secondary),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: border)),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: border)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: primary, width: 1.5)),
      ),
      filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
              backgroundColor: primary,
              foregroundColor: onPrimary,
              minimumSize: const Size(44, 48),
              shape: shape)),
      elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
              backgroundColor: primary,
              foregroundColor: onPrimary,
              minimumSize: const Size(44, 48),
              elevation: 0,
              shape: shape)),
      outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
              foregroundColor: deep,
              minimumSize: const Size(44, 48),
              side: const BorderSide(color: border),
              shape: shape)),
      textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
              foregroundColor: deep, minimumSize: const Size(44, 44))),
      bottomSheetTheme: const BottomSheetThemeData(
          backgroundColor: surface,
          modalBackgroundColor: surface,
          surfaceTintColor: Colors.transparent,
          showDragHandle: true,
          dragHandleColor: secondary),
      dialogTheme: const DialogThemeData(
          backgroundColor: surface, surfaceTintColor: Colors.transparent),
      popupMenuTheme: const PopupMenuThemeData(
          color: soft, surfaceTintColor: Colors.transparent),
      snackBarTheme: const SnackBarThemeData(
          backgroundColor: soft,
          contentTextStyle: TextStyle(color: ink),
          behavior: SnackBarBehavior.floating),
    );
  }

  static AppBar appBar(
          {required String title,
          required IconData icon,
          required String refreshLabel,
          required VoidCallback onRefresh,
          PreferredSizeWidget? sectionTabs}) =>
      AppBar(
        backgroundColor: background,
        foregroundColor: ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleSpacing: gutter,
        title: Row(children: [
          Container(
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: mint, borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, size: 18, color: primary)),
          const SizedBox(width: 10),
          Expanded(
              child: Text(title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -.2))),
        ]),
        actions: [
          IconButton(
              tooltip: refreshLabel,
              onPressed: onRefresh,
              icon: const Icon(Icons.refresh_rounded, color: secondary)),
          const SizedBox(width: 4)
        ],
        bottom: sectionTabs ??
            const PreferredSize(
                preferredSize: Size.fromHeight(1),
                child: Divider(height: 1, color: border)),
      );
}

class StudioPageIntro extends StatelessWidget {
  final String text;
  const StudioPageIntro(this.text, {super.key});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Text(text,
            style: const TextStyle(
                fontSize: 13, height: 1.5, color: StudioPageStyle.secondary)),
      );
}

/// The Studio canvas behind content cards.
class StudioPageBackground extends StatelessWidget {
  final Widget child;
  const StudioPageBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) => SizedBox.expand(
        child: DecoratedBox(
          decoration: const BoxDecoration(color: StudioPageStyle.background),
          child: child,
        ),
      );
}

/// Two destinations within a Studio section, displayed below its app bar.
class StudioSectionTabs extends StatelessWidget implements PreferredSizeWidget {
  const StudioSectionTabs({
    super.key,
    required this.labels,
    required this.icons,
    required this.selectedIndex,
    required this.onSelected,
  });

  final (String, String) labels;
  final (IconData, IconData) icons;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Size get preferredSize => const Size.fromHeight(58);

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 16, 8),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: StudioPageStyle.border)),
        ),
        child: Row(children: [
          Expanded(child: _tab(labels.$1, icons.$1, 0)),
          const SizedBox(width: 8),
          Expanded(child: _tab(labels.$2, icons.$2, 1)),
        ]),
      );

  Widget _tab(String label, IconData icon, int index) {
    final selected = selectedIndex == index;
    return Semantics(
      selected: selected,
      child: TextButton(
        onPressed: () => onSelected(index),
        style: TextButton.styleFrom(
          foregroundColor:
              selected ? StudioPageStyle.onPrimary : StudioPageStyle.secondary,
          backgroundColor:
              selected ? StudioPageStyle.primary : StudioPageStyle.soft,
          minimumSize: const Size(0, 44),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: BorderSide(
                color: selected
                    ? StudioPageStyle.primary
                    : StudioPageStyle.border),
          ),
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, size: 17),
          const SizedBox(width: 6),
          Flexible(
              child: Text(label,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis)),
        ]),
      ),
    );
  }
}

/// Shared, text-based brand remains crisp on compact dark navigation bars.
class StudioWordmark extends StatelessWidget {
  const StudioWordmark({super.key});
  @override
  Widget build(BuildContext context) => Semantics(
        label: 'Liik Studio',
        child: ExcludeSemantics(
            child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Text('liik',
                      style: TextStyle(
                          color: StudioPageStyle.ink,
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -1.6)),
                  SizedBox(width: 12),
                  Text('STUDIO',
                      style: TextStyle(
                          color: StudioPageStyle.secondary,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 2)),
                ]))),
      );
}

/// One-shot entrance which respects the device's reduced-motion setting.
class StudioEntrance extends StatelessWidget {
  final Widget child;
  const StudioEntrance({super.key, required this.child});
  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeOutCubic,
      child: child,
      builder: (context, value, child) => Opacity(
          opacity: value,
          child: Transform.translate(
              offset: Offset(0, 10 * (1 - value)), child: child)),
    );
  }
}

/// A compact chart uses only supplied data, including honest zero-value lines.
class StudioSparkline extends StatelessWidget {
  final List<double> values;
  final Color color;
  final double? revealProgress;
  const StudioSparkline(
      {super.key,
      required this.values,
      this.color = StudioPageStyle.success,
      this.revealProgress});
  @override
  Widget build(BuildContext context) {
    final chart = CustomPaint(
        painter: _StudioSparklinePainter(values, color,
            pointsOpacity: revealProgress == null
                ? 0
                : ((revealProgress! - .78) / .22).clamp(0.0, 1.0)),
        size: const Size(double.infinity, 38));
    return ExcludeSemantics(
        child: SizedBox(
      height: 38,
      width: double.infinity,
      child: revealProgress != null
          ? ClipRect(
              clipper: _StudioRevealClipper(revealProgress!.clamp(0, 1)),
              child: chart)
          : MediaQuery.disableAnimationsOf(context)
              ? chart
              : TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: const Duration(milliseconds: 750),
                  curve: Curves.easeOut,
                  child: chart,
                  builder: (_, progress, child) => ClipRect(
                      clipper: _StudioRevealClipper(progress), child: child)),
    ));
  }
}

class _StudioSparklinePainter extends CustomPainter {
  final List<double> values;
  final Color color;
  final double pointsOpacity;
  _StudioSparklinePainter(this.values, this.color, {this.pointsOpacity = 0});
  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty || size.width <= 0) return;
    final maximum = values.fold<double>(1, (a, b) => b > a ? b : a);
    final path = Path();
    final points = <Offset>[];
    for (var i = 0; i < values.length; i++) {
      final x = values.length == 1
          ? size.width / 2
          : i * size.width / (values.length - 1);
      final y = size.height -
          3 -
          values[i].clamp(0, maximum) / maximum * (size.height - 6);
      points.add(Offset(x, y));
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    if (values.length == 1) {
      canvas.drawCircle(
          Offset(
              size.width / 2,
              size.height -
                  3 -
                  values.first.clamp(0, maximum) / maximum * (size.height - 6)),
          2,
          Paint()..color = color);
      return;
    }
    final fill = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
        fill,
        Paint()
          ..shader = LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                color.withValues(alpha: .22),
                color.withValues(alpha: 0)
              ]).createShader(Offset.zero & size));
    canvas.drawPath(
        path,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round);
    if (pointsOpacity > 0) {
      for (final point in points) {
        canvas.drawCircle(point, 2.5,
            Paint()..color = color.withValues(alpha: pointsOpacity));
      }
    }
  }

  @override
  bool shouldRepaint(covariant _StudioSparklinePainter old) =>
      old.values != values ||
      old.color != color ||
      old.pointsOpacity != pointsOpacity;
}

class _StudioRevealClipper extends CustomClipper<Rect> {
  final double progress;
  const _StudioRevealClipper(this.progress);
  @override
  Rect getClip(Size size) =>
      Rect.fromLTWH(0, 0, size.width * progress, size.height);
  @override
  bool shouldReclip(_StudioRevealClipper old) => old.progress != progress;
}
