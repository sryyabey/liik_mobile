import 'package:flutter/material.dart';

/// Shared palette and layout for Studio screens.
class StudioPageStyle {
  static const background = Color(0xFFFAF6F0);
  static const ink = Color(0xFF2B2118);
  static const secondary = Color(0xFF756353);
  static const primary = Color(0xFF1F6B5A);
  static const border = Color(0xFFEADDCC);
  static const surface = Color(0xFFFFFDF9);
  static const soft = Color(0xFFF3ECE2);
  static const mint = Color(0xFFE0EFE9);
  static const deep = Color(0xFF174C40);
  static const cardCorners = BorderRadius.only(
    topLeft: Radius.circular(20),
    bottomRight: Radius.circular(20),
  );
  static const serif = ['Georgia', 'Noto Serif', 'serif'];
  static const radius = 16.0;
  static const gutter = 16.0;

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
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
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
              selected ? StudioPageStyle.deep : StudioPageStyle.secondary,
          backgroundColor:
              selected ? StudioPageStyle.mint : StudioPageStyle.surface,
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
