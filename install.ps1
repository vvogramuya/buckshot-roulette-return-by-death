param(
  [string]$GameDir = "",
  [switch]$Uninstall
)
$ErrorActionPreference = "Stop"

function Find-GameDir {
  $libs = @()
  $steam = $null
  foreach ($k in @("HKCU:\Software\Valve\Steam", "HKLM:\SOFTWARE\WOW6432Node\Valve\Steam", "HKLM:\SOFTWARE\Valve\Steam")) {
    try {
      $p = Get-ItemProperty $k -ErrorAction Stop
      if ($p.SteamPath) { $steam = $p.SteamPath; break }
      if ($p.InstallPath) { $steam = $p.InstallPath; break }
    } catch {}
  }
  if ($steam) {
    $libs += $steam
    $vdf = Join-Path $steam "steamapps\libraryfolders.vdf"
    if (Test-Path $vdf) {
      foreach ($m in Select-String -Path $vdf -Pattern '"path"\s+"([^"]+)"') {
        $libs += ($m.Matches[0].Groups[1].Value -replace '\\\\', '\')
      }
    }
  }
  foreach ($lib in ($libs | Select-Object -Unique)) {
    $root = Join-Path $lib "steamapps\common\Buckshot Roulette"
    if (Test-Path $root) {
      $exe = Get-ChildItem $root -Recurse -Filter "Buckshot Roulette.exe" -ErrorAction SilentlyContinue | Select-Object -First 1
      if ($exe) { return $exe.DirectoryName }
    }
  }
  return $null
}

if (-not $GameDir) { $GameDir = Find-GameDir }
if (-not $GameDir -or -not (Test-Path (Join-Path $GameDir "Buckshot Roulette.exe"))) {
  Write-Host "Buckshot Roulette not found automatically." -ForegroundColor Yellow
  Write-Host "Drag the folder with 'Buckshot Roulette.exe' here and press Enter"
  Write-Host "(Steam: right click the game > Manage > Browse local files):"
  $GameDir = (Read-Host).Trim('"', ' ')
  if (-not (Test-Path (Join-Path $GameDir "Buckshot Roulette.exe"))) {
    Write-Host "No 'Buckshot Roulette.exe' in that folder. Aborting." -ForegroundColor Red
    exit 1
  }
}

$modDir = Join-Path $GameDir "rezero_mod"
$cfg = Join-Path $GameDir "override.cfg"

if ($Uninstall) {
  Remove-Item -Recurse -Force $modDir -ErrorAction SilentlyContinue
  if (Test-Path $cfg) {
    if ((Get-Content $cfg -Raw) -match 'ReZeroMod') { Remove-Item -Force $cfg }
    if (Test-Path "$cfg.bak") { Move-Item "$cfg.bak" $cfg -Force }
  }
  Write-Host "Mod removed from $GameDir" -ForegroundColor Green
  exit 0
}

if ((Test-Path $cfg) -and -not ((Get-Content $cfg -Raw) -match 'ReZeroMod')) {
  Copy-Item $cfg "$cfg.bak" -Force
  Write-Host "Existing override.cfg saved as override.cfg.bak"
}
New-Item -ItemType Directory -Force $modDir | Out-Null
Copy-Item (Join-Path $PSScriptRoot "rezero_mod\*") $modDir -Force
$gdPath = (Join-Path $modDir "ReZeroMod.gd") -replace '\\', '/'
@"
[autoload]

ReZeroMod="*$gdPath"
"@ | Set-Content -Encoding ascii $cfg
Write-Host "Installed to $GameDir" -ForegroundColor Green
Write-Host "Restart the game if it is running."
