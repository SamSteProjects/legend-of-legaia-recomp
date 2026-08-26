param(
    [Parameter(Mandatory = $true)]
    [string]$BuildDirectory,
    [string]$Version = "v0.1.6-proton-playtest",
    [switch]$OverlayCacheTest,
    [string]$CacheDirectory = ""
)

$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
$stage = Join-Path $repo "dist\LegaiaRecomp-$Version"
$zip = Join-Path $repo "dist\LegaiaRecomp-windows-x64-$Version.zip"

if (-not (Test-Path (Join-Path $BuildDirectory 'LegaiaRecomp.exe'))) {
    throw "LegaiaRecomp.exe was not found in $BuildDirectory"
}
if (-not (Test-Path (Join-Path $BuildDirectory 'SDL2.dll'))) {
    throw "SDL2.dll was not found in $BuildDirectory"
}

Remove-Item -Recurse -Force $stage -ErrorAction SilentlyContinue
Remove-Item -Force $zip -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force -Path $stage, (Join-Path $stage 'bios'), (Join-Path $stage 'disc'), (Join-Path $stage 'game'), (Join-Path $stage 'saves') | Out-Null

Copy-Item (Join-Path $BuildDirectory 'LegaiaRecomp.exe') $stage
Copy-Item (Join-Path $BuildDirectory 'SDL2.dll') $stage
Copy-Item (Join-Path $repo 'README.md'), (Join-Path $repo 'settings.toml'), (Join-Path $repo 'Run LegaiaRecomp.bat') $stage
if ($OverlayCacheTest) {
    if (-not $CacheDirectory) {
        $CacheDirectory = Join-Path $BuildDirectory 'cache'
    }
    if (-not (Test-Path $CacheDirectory)) {
        throw "Overlay cache test requested, but cache was not found at $CacheDirectory"
    }
    $cacheFiles = Get-ChildItem -Recurse -File $CacheDirectory | Where-Object {
        $_.Extension -in '.dll', '.ranges'
    }
    $pairs = $cacheFiles | Where-Object { $_.Extension -eq '.dll' }
    if (-not $pairs) {
        throw "Overlay cache test requested, but no shard DLLs were found at $CacheDirectory"
    }
    Copy-Item (Join-Path $repo 'game.overlay-cache-test.toml') (Join-Path $stage 'game.toml')
    Copy-Item (Join-Path $repo 'game.static-only.toml'), (Join-Path $repo 'Run Static Overlay Fallback.bat'), (Join-Path $repo 'PROTON_TESTING.md') $stage
    $cacheRoot = (Resolve-Path $CacheDirectory).Path.TrimEnd([char[]]'\/')
    foreach ($cacheFile in $cacheFiles) {
        $relative = $cacheFile.FullName.Substring($cacheRoot.Length).TrimStart([char[]]'\/')
        $destination = Join-Path (Join-Path $stage 'cache') $relative
        New-Item -ItemType Directory -Force -Path (Split-Path -Parent $destination) | Out-Null
        Copy-Item $cacheFile.FullName $destination
    }
} else {
    Copy-Item (Join-Path $repo 'game.toml') $stage
}
Copy-Item (Join-Path $repo 'bios\README.md') (Join-Path $stage 'bios')
Copy-Item (Join-Path $repo 'disc\README.md') (Join-Path $stage 'disc')
Copy-Item (Join-Path $repo 'game\README.md') (Join-Path $stage 'game')

Compress-Archive -Path $stage -DestinationPath $zip -CompressionLevel Optimal
& tar -tf $zip | Select-String -Pattern '\.(bin|cue|mcd)$|SCUS_942\.54|SCPH1001\.BIN|psx_' | ForEach-Object {
    throw "Refusing to publish restricted payload or diagnostics: $_"
}
Write-Host "Created $zip"
