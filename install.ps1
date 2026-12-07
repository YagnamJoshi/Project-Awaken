param([string]$ProjectRoot = (Get-Location).Path)
$ErrorActionPreference = 'Stop'
$ProjectRoot = (Resolve-Path -LiteralPath $ProjectRoot).Path
if (!(Test-Path (Join-Path $ProjectRoot 'pubspec.yaml')) -or !(Test-Path (Join-Path $ProjectRoot 'windows')) -or !(Test-Path (Join-Path $ProjectRoot 'android'))) { throw 'Run from the existing Flutter project root.' }
if ((Get-Content (Join-Path $ProjectRoot 'pubspec.yaml') -Raw) -notmatch '(?m)^name:\s*project_awaken\s*$') { throw 'Unexpected Dart project name.' }
$backup = Join-Path (Split-Path $ProjectRoot -Parent) ('awaken-stage1-backup-' + (Get-Date -Format 'yyyyMMdd-HHmmss'))
New-Item -ItemType Directory -Path $backup | Out-Null
$files = Get-ChildItem -LiteralPath $PSScriptRoot -Recurse -File -Force | Where-Object { $_.Name -ne 'install.ps1' }
foreach ($file in $files) {
  $relative = $file.FullName.Substring($PSScriptRoot.Length + 1)
  $target = Join-Path $ProjectRoot $relative
  if (Test-Path -LiteralPath $target) {
    $saved = Join-Path $backup $relative
    New-Item -ItemType Directory -Path (Split-Path $saved -Parent) -Force | Out-Null
    Copy-Item -LiteralPath $target -Destination $saved
  }
}
foreach ($name in @('pubspec.yaml','pubspec.lock','.gitignore')) {
  $path = Join-Path $ProjectRoot $name
  if (Test-Path -LiteralPath $path) { Copy-Item -LiteralPath $path -Destination $backup }
}
Set-Location -LiteralPath $ProjectRoot
function Run-Flutter { & flutter @args; if ($LASTEXITCODE -ne 0) { throw "Flutter failed: $args" } }
Run-Flutter pub add flutter_riverpod go_router shared_preferences
foreach ($file in $files) {
  $relative = $file.FullName.Substring($PSScriptRoot.Length + 1)
  $target = Join-Path $ProjectRoot $relative
  New-Item -ItemType Directory -Path (Split-Path $target -Parent) -Force | Out-Null
  Copy-Item -LiteralPath $file.FullName -Destination $target -Force
}
$pub = Get-Content pubspec.yaml -Raw
$pub = $pub -replace '(?m)^version:.*$', 'version: 0.1.0+1'
[IO.File]::WriteAllText((Join-Path $ProjectRoot 'pubspec.yaml'),$pub,[Text.UTF8Encoding]::new($false))
Add-Content .gitignore @'

# Private Awaken data
.env
.env.*
!.env.example
*.db
*.sqlite
*.sqlite3
*.db-wal
*.db-shm
*.jks
*.keystore
key.properties
/private_data/
/backups/
/imports/
'@
& dart format lib test
if ($LASTEXITCODE -ne 0) { throw 'Formatting failed' }
Run-Flutter pub get
Run-Flutter analyze
Run-Flutter test
Write-Host "Foundation checks passed. Backup: $backup"
