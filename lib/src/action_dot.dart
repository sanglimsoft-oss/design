import 'package:flutter/material.dart';

/// The round button for the main action of a screen.
class ActionDot extends StatelessWidget {
  const ActionDot({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.size = 48,
  }) : assert(size >= 48, 'Smaller targets are hard to hit.');

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final double size;

  @override
  Widget build(BuildContext context) => IconButton.filled(
    tooltip: tooltip,
    onPressed: onPressed,
    iconSize: size * 0.5,
    style: IconButton.styleFrom(
      fixedSize: Size.square(size),
      padding: EdgeInsets.zero,
      shape: const CircleBorder(),
    ),
    icon: Icon(icon),
  );
}
