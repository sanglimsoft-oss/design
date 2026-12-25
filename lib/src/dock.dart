import 'package:flutter/material.dart';

import 'tokens.dart';

/// The bar at the bottom of a screen: the main action, what it acts on, and
/// one way to more. Put it in `Scaffold.bottomNavigationBar`.
class ActionDock extends StatelessWidget {
  const ActionDock({
    super.key,
    required this.action,
    required this.title,
    this.caption,
    this.trailing,
    this.onTap,
  });

  /// Usually an `ActionDot`.
  final Widget action;
  final String title;
  final String? caption;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(SlGap.m, SlGap.s, SlGap.m, SlGap.m),
      child: Material(
        color: theme.colorScheme.surfaceContainer,
        borderRadius: slCorners,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                action,
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall,
                      ),
                      if (caption != null)
                        Text(
                          caption!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),
                ),
                ?trailing,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
