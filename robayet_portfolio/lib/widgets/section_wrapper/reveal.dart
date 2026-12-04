part of '../section_wrapper.dart';

class ScrollRevealScope extends InheritedWidget {
  final ScrollController controller;

  const ScrollRevealScope({
    super.key,
    required this.controller,
    required super.child,
  });

  static ScrollController? maybeOf(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<ScrollRevealScope>()
      ?.controller;

  @override
  bool updateShouldNotify(ScrollRevealScope oldWidget) =>
      controller != oldWidget.controller;
}

/// Shared section layout, heading treatment and subtle grid backdrop.
