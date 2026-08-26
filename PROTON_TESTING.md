# Steam Deck / Proton dynamic-cache test

This is still a Windows x64 executable running through Proton. The bundled
cache therefore contains Windows PE DLL shards under `cache/SCUS-94254/gcc/win-x64/`.
They are loaded by the Windows runtime inside Proton; native Linux `.so` shards
are neither required nor compatible with this package.

## Normal test

1. Add `LegaiaRecomp.exe` as a non-Steam game.
2. Set **Start In** to the extracted package directory.
3. Force Proton Experimental or a current Proton GE build.
4. Launch the EXE directly. The package's `game.toml` enables the guarded cache.

The shipped cache is read-only coverage prepared by the developer. Runtime
autocompilation is not configured, so Proton does not need Python, GCC, TinyCC,
or a writable compiler toolchain.

## Static-only fallback

If an overlay becomes stale, freezes, crashes, or behaves differently from the
Windows control, set Steam's launch options to:

```text
%command% --game game.static-only.toml
```

Keep **Start In** pointed at the package directory. This disables the dynamic
DLL cache but retains the known static overlays compiled into the executable.

## What to report

Include the Proton version, SteamOS version, exact game location/action, whether
the problem reproduces with `game.static-only.toml`, and a `Ctrl+F12` snapshot
or crash report. A problem that occurs only with the normal `game.toml` is a
dynamic-cache regression; one that occurs in both modes is not.
