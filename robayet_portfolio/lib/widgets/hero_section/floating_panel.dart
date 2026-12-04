part of '../hero_section.dart';

class _FloatingPanel extends StatelessWidget {
  final Widget child;
  const _FloatingPanel({required this.child});

  @override
  Widget build(BuildContext context) => RepaintBoundary(child: child);
}
