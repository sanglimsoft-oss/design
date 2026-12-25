#!/usr/bin/env python3
"""Writes the app icon sources to icons/<app>.svg.

One idea per icon: ink line work on the dark ground, one part in the accent.
Everything stays inside 24..76 so Android masks never cut it.
"""
import pathlib

GROUND, INK, SAND, SOFT = "#101113", "#ECECEC", "#C9B48A", "#5E6167"
L = f'fill="none" stroke="{INK}" stroke-width="5" stroke-linecap="round" stroke-linejoin="round"'
A = L.replace(INK, SAND)
S = L.replace(INK, SOFT)


def grid(cells, x0=26, y0=26, step=12.4, size=10.4):
    color = {"#": INK, "o": SAND, ".": SOFT}
    return "".join(
        f'<rect x="{x0 + x * step:.1f}" y="{y0 + y * step:.1f}" width="{size}" height="{size}" rx="2" fill="{color[c]}"/>'
        for y, row in enumerate(cells) for x, c in enumerate(row) if c in color
    )


ICONS = {
    "whitenoise": f'<path {L} d="M26 44v12M38 32v36M62 36v28M74 44v12"/><path {A} d="M50 26v48"/>',
    "studytimer": f'<circle {S} cx="50" cy="50" r="23"/><path {A} d="M50 27a23 23 0 0 1 16 39.500"/><path {L} d="M50 38v12h9"/>',
    "daycounter": f'<rect {L} x="27" y="31" width="46" height="42" rx="7"/><path {L} d="M27 44h46M39 25v11M61 25v11"/><circle cx="50" cy="59" r="6" fill="{SAND}"/>',
    "patternwallpaper": "".join(f'<circle cx="{x}" cy="{y}" r="6.500" fill="{SAND if (x, y) == (50, 50) else INK}"/>' for x, y in [(32, 32), (68, 32), (50, 50), (32, 68), (68, 68)]) + "".join(f'<circle cx="{x}" cy="{y}" r="3.500" fill="{SOFT}"/>' for x, y in [(50, 32), (32, 50), (68, 50), (50, 68)]),
    "memetext": f'<rect {L} x="26" y="28" width="48" height="44" rx="7"/><path {A} d="M36 39h28"/><path {L} d="M37 53q13 17 26 0"/>',
    "videotogif": f'<rect {L} x="26" y="32" width="48" height="36" rx="6"/><path {S} d="M35 32v36M65 32v36"/><path d="M45 42l13 8-13 8z" fill="{SAND}"/>',
    "storyboard": f'<rect {L} x="26" y="28" width="21" height="19" rx="4"/><rect {L} x="53" y="28" width="21" height="19" rx="4"/><rect {L} x="26" y="53" width="21" height="19" rx="4"/><rect x="51" y="51" width="25" height="23" rx="5" fill="{SAND}"/>',
    "gardenplan": f'<path {S} d="M27 73h46"/><path {L} d="M50 73V45"/><path {L} d="M50 56q-18 0-19-17 18 0 19 17z"/><path d="M50 47q0-19 21-20 0 20-21 20z" fill="{SAND}"/>',
    "artape": f'<path {L} d="M28 62h44v-14H28z"/><path {L} d="M39 48v6M50 48v8M61 48v6"/><path {A} d="M28 34h44"/><circle cx="28" cy="34" r="5" fill="{SAND}"/><circle cx="72" cy="34" r="5" fill="{SAND}"/>',
    "wallpaint": f'<rect x="27" y="27" width="38" height="17" rx="5" fill="{SAND}"/><path {L} d="M65 35h8v17H50v7"/><path {L} d="M46 60h8v13h-8z"/>',
    "rpgmap": grid(["##..", "###.", ".#o#", "..##"]),
    "scoreboard": f'<rect x="28" y="50" width="11" height="24" rx="3" fill="{INK}"/><rect x="44.500" y="28" width="11" height="46" rx="3" fill="{SAND}"/><rect x="61" y="40" width="11" height="34" rx="3" fill="{INK}"/>',
    "musictempo": f'<path {L} d="M41 66V32l28-6v34"/><circle cx="35" cy="66" r="7" fill="{INK}"/><circle cx="63" cy="60" r="7" fill="{SAND}"/>',
    "crossstitch": "".join(f'<path {A if (x, y) == (50, 50) else L} d="M{x-6} {y-6}l12 12M{x+6} {y-6}l-12 12"/>' for x, y in [(50, 30), (30, 50), (50, 50), (70, 50), (50, 70)]),
    "shoppinglist": f'<path {L} d="M50 33h24M50 50h24M50 67h24"/><path {A} d="M26 33l5 5 9-10"/><circle {S} cx="33" cy="50" r="5"/><circle {S} cx="33" cy="67" r="5"/>',
    "flowchart": f'<rect {L} x="38" y="25" width="24" height="13" rx="6.500"/><path {S} d="M50 38v24M33 62v-9h34v9"/><rect {L} x="25" y="62" width="17" height="12" rx="3"/><rect x="56" y="59.500" width="22" height="17" rx="4" fill="{SAND}"/>',
    "sheetviewer": f'<rect {L} x="26" y="29" width="48" height="42" rx="6"/><path {S} d="M42 32v36M58 32v36M29 43h42M29 57h42"/><rect x="42" y="43" width="16" height="14" fill="{SAND}"/>',
    "diamondpainting": f'<path {L} d="M36 30h28l11 14-25 29-25-29z"/><path {S} d="M25 44h50"/><path d="M41 44h18l-9 27z" fill="{SAND}"/>',
    "timelapse": f'<circle {L} cx="50" cy="50" r="23"/><path d="M50 50V33a17 17 0 0 1 14.700 25.500z" fill="{SAND}"/>',
    "voicechanger": f'<rect {L} x="41" y="25" width="18" height="30" rx="9"/><path {L} d="M31 48a19 19 0 0 0 38 0M50 67v8"/><path {A} d="M50 35v10"/>',
    "logomaker": f'<circle {L} cx="42" cy="42" r="16"/><path d="M50 50h24v24H50z" fill="{SAND}"/>',
    "tallycounter": f'<path {L} d="M31 30v40M42 30v40M53 30v40M64 30v40"/><path {A} d="M25 63l50-26"/>',
    "photovault": f'<rect {L} x="27" y="44" width="46" height="30" rx="7"/><path {L} d="M37 44v-6a13 13 0 0 1 26 0v6"/><path {A} d="M36 67l9-9 7 6 5-4 7 7"/>',
    "manualcamera": f'<circle {S} cx="50" cy="50" r="24"/><path {L} d="M50 26v7M74 50h-7M50 74v-7M26 50h7"/><path {A} d="M50 50l11-13"/><circle cx="50" cy="50" r="6" fill="{INK}"/>',
    "keyboardthemes": f'<rect {L} x="24" y="33" width="52" height="34" rx="7"/>' + "".join(f'<circle cx="{x}" cy="44" r="2.800" fill="{INK}"/>' for x in (35, 45, 55, 65)) + f'<path {A} d="M39 57h22"/>',
}

if __name__ == "__main__":
    out = pathlib.Path(__file__).parent.parent / "icons"
    out.mkdir(exist_ok=True)
    for name, body in ICONS.items():
        (out / f"{name}.svg").write_text(
            f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100">\n'
            f'<rect width="100" height="100" fill="{GROUND}"/>\n<g>{body}</g>\n</svg>\n'
        )
    print(len(ICONS), "icons")
