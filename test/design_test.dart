import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sanglimsoft_design/sanglimsoft_design.dart';

double contrast(Color a, Color b) {
  final x = a.computeLuminance(), y = b.computeLuminance();
  return ((x > y ? x : y) + 0.05) / ((x > y ? y : x) + 0.05);
}

Future<void> pump(
  WidgetTester tester,
  Widget child, {
  Brightness brightness = Brightness.dark,
  double textScale = 1,
}) async {
  tester.view.physicalSize = const Size(320, 640);
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  await tester.pumpWidget(
    MaterialApp(
      theme: sanglimTheme(brightness),
      home: Scaffold(body: child),
    ),
  );
}

void main() {
  test('text is readable on every surface', () {
    for (final brightness in Brightness.values) {
      final c = sanglimScheme(brightness);
      for (final (name, fg, bg) in [
        ('ink on ground', c.onSurface, c.surface),
        ('ink on panel', c.onSurface, c.surfaceContainer),
        ('ink on raised', c.onSurface, c.surfaceContainerHighest),
        ('muted on ground', c.onSurfaceVariant, c.surface),
        ('muted on panel', c.onSurfaceVariant, c.surfaceContainer),
        ('chosen', c.onPrimary, c.primary),
        ('chosen segment', c.onSecondaryContainer, c.secondaryContainer),
        ('accent on ground', c.tertiary, c.surface),
        ('error on ground', c.error, c.surface),
      ]) {
        expect(
          contrast(fg, bg),
          greaterThanOrEqualTo(4.5),
          reason: '$brightness $name',
        );
      }
    }
  });

  testWidgets('a chosen chip and tile swap ink and ground', (tester) async {
    await pump(
      tester,
      Column(
        children: [
          ChoiceChip(
            label: const Text('On'),
            selected: true,
            onSelected: (_) {},
          ),
          SizedBox(
            height: 90,
            child: SlTile(
              label: 'Rain',
              icon: Icons.umbrella,
              selected: true,
              onTap: () {},
            ),
          ),
        ],
      ),
    );
    Color? color(String text) => tester
        .widget<RichText>(
          find.descendant(of: find.text(text), matching: find.byType(RichText)),
        )
        .text
        .style
        ?.color;
    expect(color('On'), SlTone.dark.ground);
    expect(color('Rain'), SlTone.dark.ground);
  });

  for (final brightness in Brightness.values) {
    testWidgets('everything fits large text, $brightness', (tester) async {
      await pump(
        tester,
        Builder(
          builder: (context) => CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(
                child: HeroNumber('20,000', unit: 'Hz', caption: 'Tap to type'),
              ),
              const SliverToBoxAdapter(
                child: Center(
                  child: RingGauge(
                    progress: 0.4,
                    child: HeroNumber('120:00:00', caption: 'left'),
                  ),
                ),
              ),
              SliverGrid(
                gridDelegate: tileGrid(context, captions: true),
                delegate: SliverChildListDelegate([
                  SlTile(
                    label: 'A long label for a tile',
                    value: '1,234,567',
                    caption: 'and a long caption',
                    onTap: () {},
                  ),
                  SlTile(label: 'Fan', icon: Icons.air, onTap: () {}),
                ]),
              ),
              SliverToBoxAdapter(
                child: ActionDock(
                  action: ActionDot(
                    icon: Icons.play_arrow,
                    tooltip: 'Play',
                    onPressed: () {},
                  ),
                  title: 'Heavy rain and a long name',
                  caption: 'Stops in 30 minutes',
                  trailing: const Icon(Icons.expand_less),
                ),
              ),
            ],
          ),
        ),
        brightness: brightness,
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -900));
      await tester.pump();
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('about rows show the address when it cannot open', (
    tester,
  ) async {
    const channel = MethodChannel('plugins.flutter.io/url_launcher');
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
      channel,
      (_) async => throw PlatformException(code: 'none'),
    );
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    await pump(
      tester,
      ListView(
        children: const [
          AboutTiles(
            appName: 'App',
            sourceUrl: 'https://example.com/app',
            organizationUrl: 'https://example.com',
            supportEmail: 'help@example.com',
          ),
        ],
      ),
    );
    await tester.tap(find.text('Source code'));
    await tester.pumpAndSettle();
    expect(find.text('https://example.com/app'), findsNWidgets(2));
  });
}
