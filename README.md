# CrossSider

How it works

CrossSider draws a crosshair in the middle of the screen using a transparent, always-on-top window that lets the mouse click through. It does not inject code into the game, read its memory or install hooks. To the game, it is just another window.

Features
14 built-in crosshairs you can recolor, resize, tilt and offset, with a color picker and a separate profile per crosshair.
Import PNG, animated GIF or SVG by dragging the file onto the window.
Crosshair editor: cross, T or X shapes; round, square or diamond ring; center dot; outline; per-part opacity.
Auto-centered at any resolution or Windows scale, on the monitor of the active window. Optional: center on the game window, or show the crosshair only when a window with a given title is active.
Move the crosshair with the arrow keys (can be switched off for games that use the arrows).
Toggle hotkey (default F8), tray icon, start hidden and start with Windows (all optional).
Interface in English, Portuguese and Spanish.
Low resource use: only the active crosshair is kept in memory, and the window is redrawn only when needed.
Download and run
Download the zip from Releases and extract it anywhere (do not run it from inside the zip).
Run CrossSider.exe. Press F8 to show or hide the crosshair.

Requirements: Windows 10 (version 1703 or newer) or Windows 11, 64-bit.

Windows SmartScreen may warn about an unknown app because the program is not code-signed: click More info, then Run anyway.

Your settings (mira.cfg), your crosshairs (the miras folder) and crosssider-log.txt are saved in %APPDATA%\CrossSider (type %appdata% in File Explorer), so the program can sit anywhere, even on the Desktop. For a portable setup, create an empty folder named miras next to the .exe: it then saves everything there. To uninstall, delete the program and that folder.

<img width="1106" height="677" alt="CrossSider" src="https://github.com/user-attachments/assets/ee922407-d481-46dc-89ee-6d39176a905c" />


Build from source

Install Rust and the Visual Studio Build Tools (C++ desktop workload), then:

cd source code
cargo build --release

The result is source code\target\release\crosssider.exe. In the full package you can also double-click COMPILAR.bat. (source code is the source code folder.)

Limitations and troubleshooting
It works in windowed and borderless-window games. It does not show in exclusive fullscreen: switch the game to borderless window.
If the crosshair does not appear: check that it was not toggled off (F8), that the window-title filter in Options is empty or matches the game, and that the color alpha is not 0.
If settings or imported crosshairs are not saved, check that you can write to %APPDATA%\CrossSider.
Do not run it as administrator: Windows blocks dragging files onto elevated programs.
Antivirus tools sometimes flag new unsigned programs by mistake. The source is here for you to read and build.
Online games

This project is not affiliated with any game or company. It only draws an image over the screen and gives no aim assistance, but games and anti-cheat systems may treat third-party programs differently and can change their rules at any time. Use it at your own risk and check the game's rules first.

Credits and license
CrossSider is released under the MIT license.
