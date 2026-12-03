# settings

VS Code and Visual Studio settings.

- **Save from this machine:** `.\sync.ps1`, then commit and push.
- **Load on another machine:** clone, `.\sync.ps1 -Import`.

## Visual Studio (one-time setup per machine)

Tools > Options > Environment > Import and Export Settings >
"Automatically save my settings to this file" → `<repo>\vs\settings.vssettings`.

VS then keeps that file current on its own; `-Import` loads it.

# templates

Install:
dotnet new install <repo>\templates\CamSln

Uninstall:
dotnet new uninstall <repo>\templates\CamSln
