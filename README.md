# SanglimSoft Design

The look shared by the [SanglimSoft open-source apps](https://github.com/sanglimsoft-oss): one theme and a few
widgets, for Flutter. 한국어: 상림소프트 오픈소스 앱의 공통 디자인입니다.

## The idea

- A near-black (or warm off-white) ground, grey panels, no shadows.
- Choosing something swaps ink and ground. No app needs its own brand color to show state.
- The number a screen is about is very large and thin.
- One sand accent, used for progress only.
- Color belongs to the content: a photo, a pattern, a map.

## Use

```yaml
dependencies:
  sanglimsoft_design:
    git:
      url: https://github.com/sanglimsoft-oss/design.git
      ref: v1.1.0
```

```dart
MaterialApp(
  theme: sanglimTheme(Brightness.light),
  darkTheme: sanglimTheme(Brightness.dark),
  home: Scaffold(
    body: const Center(
      child: RingGauge(
        progress: 0.4,
        child: HeroNumber('30:00', caption: 'left'),
      ),
    ),
    bottomNavigationBar: ActionDock(
      action: ActionDot(icon: Icons.play_arrow, tooltip: 'Play', onPressed: play),
      title: 'Heavy rain',
      caption: 'Stops in 30 minutes',
    ),
  ),
);
```

| Widget | For |
|---|---|
| `SlTile`, `tileGrid` | Something to choose or open, with an icon or a number |
| `HeroNumber` | The one number a screen is about |
| `RingGauge` | Progress around that number |
| `ActionDock` | The main action at the bottom, and what it acts on |
| `ActionDot` | The round action button |
| `AboutTiles` | Source, contact and license rows of a settings screen (English and Korean) |

Standard Material widgets (chips, sliders, buttons, sheets, dialogs) follow the theme. Colors are in `SlTone`,
spacing in `SlGap`.

## App icons

`icons/` holds the icon of every app as SVG, written by `tool/icons.py`: ink line work on the dark ground with one
part in the accent. They are not covered by the license.

## Checks

`flutter test` checks that text has a contrast of at least 4.5 on every surface in both brightnesses, and that
the widgets fit a 320-point screen with text at twice the size.

## License

Apache-2.0. The SanglimSoft name, app names, icons and logos are not included; see `NOTICE`.
