## v0.1.5 Playtest

This build incorporates the tested runtime fixes that were missing from the
earlier upstream-refresh packages.

- Restores Legaia's CD/XA callback timing path used by battle actions.
- Fixes the Healing Leaf / Spirit wait regression and preserves the normal
  response-visibility timing used for battle XA audio.
- Restores correct XA sector arrival and seek-position behavior for consecutive
  battle clips, including Hyper Arts.
- Includes the portable launcher and default gamepad configuration.

This package contains no game, BIOS, or save data. Follow `README.md` after
extracting it, then report reproducible issues through GitHub Issues with your
release version, Windows version, location, action, screenshots, and any
generated crash report or Ctrl+F12 snapshot.
