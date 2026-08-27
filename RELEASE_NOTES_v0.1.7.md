# Legend of Legaia Recompiled v0.1.7 Diagnostic Playtest

This playtest keeps the guarded dynamic-overlay-cache setup from v0.1.6 and
adds an always-on, bounded hitch recorder so short recovered pauses can be
diagnosed on machines where the game behaves differently from the development
system.

## What changed

- Records a compact rolling runtime history by default.
- Automatically preserves `psx_hitch_report.json` after a severe brief hitch.
- Restores manual diagnostic capture with **Ctrl + F12**.
- Adds the Steam Deck/controller capture chord **Select + L3 + R3**.
- Preserves the latest and previous manual reports without producing an
  unbounded collection of files.
- Retains the tested Legaia CD/XA sequencing corrections, static overlays, and
  guarded content-addressed dynamic overlay shards.
- Keeps the static-overlay fallback configuration for A/B testing.

## What to test

Please pay particular attention to Healing Leaf and other items, Spirit,
Hyper Arts, summons, FMVs, menus, and ordinary field movement. If a brief pause
occurs, wait a moment for the automatic report or press the manual capture chord
immediately afterward.

## Reporting a problem

Include your Windows version or SteamOS/Proton version, hardware, renderer,
exact location and action, whether it reproduces from a fresh process, and the
generated `psx_hitch_report.json` or `psx_manual_snapshot.json`.

Do not upload game images, BIOS files, extracted executables, or memory-card
data.

## Legal requirement

This package contains no Sony BIOS or Legend of Legaia game data. Supply your
own legally obtained USA game image and PlayStation BIOS as described in the
included README.
