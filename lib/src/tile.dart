import 'package:flutter/material.dart';

import 'tokens.dart';

/// A block to choose or open. The chosen one swaps ink and ground.
class SlTile extends StatelessWidget {
  const SlTile({
    super.key,
    required this.label,
    this.icon,
    this.value,
    this.caption,
    this.selected = false,
    required this.onTap,
    this.onLongPress,
  }) : assert(icon == null || value == null, 'Use an icon or a value.');

  final String label;
  final IconData? icon;

  /// A short number shown large in place of the icon.
  final String? value;
  final String? caption;
  final bool selected;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final c = theme.colorScheme;
    final foreground = selected ? c.onPrimary : c.onSurface;
    final soft = selected ? c.onPrimary : c.onSurfaceVariant;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? c.primary : c.surfaceContainer,
        borderRadius: slCorners,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          onLongPress: onLongPress,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (icon != null) Icon(icon, color: foreground, size: 22),
                if (value != null)
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        value!,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: foreground,
                          fontWeight: FontWeight.w200,
                        ),
                      ),
                    ),
                  ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: foreground,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (caption != null)
                      Text(
                        caption!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(color: soft),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The grid tiles sit in. Rows grow with the system text size.
SliverGridDelegate tileGrid(BuildContext context, {bool captions = false}) =>
    SliverGridDelegateWithMaxCrossAxisExtent(
      maxCrossAxisExtent: 220,
      mainAxisExtent:
          60 + MediaQuery.textScalerOf(context).scale(captions ? 46 : 28),
      mainAxisSpacing: SlGap.s,
      crossAxisSpacing: SlGap.s,
    );
