# Legend of Legaia Recompiled v0.1.6 Dynamic Cache / Proton Test

This is an opt-in prerelease for testing the refreshed PSXRecomp dynamic-overlay
loader on Windows and Steam Deck/Proton. It does not replace v0.1.5 yet.

## What changed

- Enables guarded dynamic-overlay caching in the normal `game.toml`.
- Ships three Windows x64 shard pairs produced by a clean 3/3 strict preflight.
- Verifies every dynamic native dispatch against the code currently in guest RAM.
- Leaves runtime shard compilation disabled; no compiler or Python installation is
  required.
- Includes `game.static-only.toml` as a comparison and recovery path.
- Retains the refreshed runtime's baked Legend of Legaia CD/XA timing behavior.

The bundled shards are Windows DLLs because this remains a Windows x64 build.
When the build runs through Proton, the Windows runtime loads those DLLs; this is
not a native Linux package.

## Validation completed

- The guarded shard loader was confirmed active on Windows.
- A bundled shard was confirmed loaded by the running process.
- The current package completed the local Windows gameplay check without the
  previously observed problems.

This does not prove that every machine or Proton version will behave identically.
The purpose of this prerelease is to collect that comparison.

## Steam Deck / Proton

Add `LegaiaRecomp.exe` as a non-Steam game, set **Start In** to the extracted
package directory, and force Proton Experimental or a current Proton GE build.
See `PROTON_TESTING.md` inside the package for complete instructions.

If the normal launch freezes, crashes, or performs worse, use this Steam launch
option to compare against the static-overlay path:

```text
%command% --game game.static-only.toml
```

## Reporting a problem

Please include:

- Windows version, or SteamOS and Proton version
- CPU, GPU, and renderer
- Exact location and action that caused the problem
- Whether it occurs in both normal and static-only modes
- Whether it is repeatable after a fresh process start
- A `Ctrl+F12` snapshot or crash report when available

Do not upload game, BIOS, or save data with a report.

## Legal requirement

This package contains no Sony BIOS or Legend of Legaia game data. You must supply
your own legally obtained USA game image and PlayStation BIOS as described in the
included README.

## Package checksum

`LegaiaRecomp-windows-x64-v0.1.6-dynamic-cache-test.zip`

SHA-256: `852FC361FC4A8F494F8E63FA1622894F3D968AD9015EF5EED851C4035484F475`
