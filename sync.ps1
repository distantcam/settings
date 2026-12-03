# Usage: .\sync.ps1          -> copy settings from this machine into the repo
#        .\sync.ps1 -Import  -> copy settings from the repo onto this machine
param([switch]$Import)

$repo = Join-Path $PSScriptRoot 'vscode'
$user = "$env:APPDATA\Code\User"
$files = 'settings.json', 'keybindings.json', 'tasks.json', 'snippets'

if ($Import) {
    New-Item -ItemType Directory -Force $user | Out-Null
    foreach ($f in $files) { if (Test-Path "$repo\$f") { Copy-Item "$repo\$f" $user -Recurse -Force } }
    Get-Content "$repo\extensions.txt" | ForEach-Object { code --install-extension $_ }
    # Visual Studio: loads vs\settings.vssettings (also opens VS)
    $devenv = & "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe" -latest -property productPath
    if ($devenv -and (Test-Path "$PSScriptRoot\vs\settings.vssettings")) {
        & $devenv /ResetSettings "$PSScriptRoot\vs\settings.vssettings"
    }
} else {
    New-Item -ItemType Directory -Force $repo | Out-Null
    foreach ($f in $files) { if (Test-Path "$user\$f") { Copy-Item "$user\$f" $repo -Recurse -Force } }
    code --list-extensions | Set-Content "$repo\extensions.txt"
    # Visual Studio exports itself: see README
}
