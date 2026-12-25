import 'package:flutter/material.dart';

/// The one number a screen is about, large and thin.
class HeroNumber extends StatelessWidget {
  const HeroNumber(this.value, {super.key, this.unit, this.caption});

  final String value;
  final String? unit;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text.rich(
            TextSpan(
              text: value,
              children: [
                if (unit != null)
                  TextSpan(
                    text: ' $unit',
                    style: const TextStyle(fontSize: 24),
                  ),
              ],
            ),
            maxLines: 1,
            style: theme.textTheme.displayLarge?.copyWith(
              color: theme.colorScheme.onSurface,
              fontWeight: FontWeight.w200,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
        if (caption != null)
          Text(
            caption!,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}
