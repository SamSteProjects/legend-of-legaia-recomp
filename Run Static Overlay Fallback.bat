@echo off
setlocal
cd /d "%~dp0"

rem Disable the dynamic cache while retaining the overlays compiled into the EXE.
set "PSX_OVERLAY_AUTOCOMPILE_OFF=1"
"%~dp0LegaiaRecomp.exe" --game "%~dp0game.static-only.toml"
