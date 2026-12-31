# QuickZoom · x3GPS add-on

**Original [x3GPS](https://github.com/Alexr03/x3GPS) by [Alexr03](https://github.com/Alexr03). QuickZoom by legal7k.**

Tap **D-pad Down** to see more of the road ahead. The minimap zooms out to 30%, the widest setting in the x3GPS menu, for four seconds. Tap again to restart the timer or hold Down longer to keep the wider view. QuickZoom then restores your x3GPS zoom for walking or driving. The game still receives the button press.

[Download QuickZoom for Windows x64](https://github.com/legal7k/QuickZoom/releases/latest) · [Português](README.pt-BR.md)

## Installation

Tested with Tequila on Windows x64, GTA VI build 1.0.2.1 in offline story mode, VISE 1.2.2 with Luau enabled and a DualSense. Other builds may be incompatible. Save your game first.

**This unofficial add-on includes a modified build of [x3GPS v0.4.0](https://github.com/Alexr03/x3GPS/tree/v0.4.0).** The original DLL lacks the QuickZoom interface. If you already run a newer x3GPS, replacing it will also replace its newer features.

1. Close the game and launcher. Back up your existing x3GPS DLL, INI and any earlier QuickZoom files outside the active mod folders.
2. Download the Windows ZIP from Releases. Extract it into the launcher folder, merging the three folders below. Keep your existing x3gps.ini. Use only one copy of x3GPS.
3. Start the game and tap D-pad Down during free roam. If nothing changes, check vise.log for QuickZoom and mods/x3gps.log for the 30% zoom entry.

| File | Purpose |
| --- | --- |
| mods/x3GPS.dll | Alexr03’s GPS with a temporary zoom override |
| plugins/QuickZoom.asi | Passes VISE events to the modified DLL |
| scripts/QuickZoom.luau | Handles controller input, gameplay checks and timing |

To uninstall, close the game and launcher, remove the three files above and restore your backups. QuickZoom does not rewrite your saved zoom settings.

## Build from source

Use Visual Studio 2022 C++ Build Tools and CMake 3.24 or later.

~~~powershell
cmake -S . -B build -G "Visual Studio 17 2022" -A x64
cmake --build build --config Release
ctest --test-dir build -C Release
~~~

Use the DLL and ASI in build/Release with the Luau script in this repository. The tests cover the upstream arrows, menu and title detection. Test the controller and visible zoom in game.

## Credits and licenses

- **Alexr03** wrote the original GPS, routing, minimap zoom and menu. This project builds on [commit f3a0f75](https://github.com/Alexr03/x3GPS/commit/f3a0f750c958da58bdd981c6bb9e87f9908a8a82). The [original MIT license](LICENSE) is included.
- **legal7k** added the D-pad shortcut, VISE bridge and timed override.
- **letilav0** provides the [VISE](https://github.com/letilav0/VISE) public API. See [LICENSE-VISE.txt](LICENSE-VISE.txt).
- Alexr03 credits [Route Arrows](https://github.com/SpysyWeeb/route-arrows) by SpysyWeeb and [GPS HUD](https://github.com/garuspl/gta6-gps-hud) by garuspl for research on route markers and directions.

**No Rockstar Games files are distributed.** This independent project is unaffiliated with Rockstar Games or Take-Two Interactive. Please report QuickZoom issues here so they can be distinguished from issues in the original x3GPS.
