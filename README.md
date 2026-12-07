# STARPORT64 Raw

Input plugin for N64 emulators that lets the game talk to real N64 controllers through
**STARPORT64**, the 4-in-1 N64 controller adapter (remapper, switcher, input display, PC adapter) by MAXZ (maxzmakes). The game receives exactly the same controller values
as on a real console, including the button mapping and stick calibration set up on the STARPORT64 web page.

- `starport64raw.dll` – Project64 1.6 – 3.x (32 bit)
- `mupen64plus-input-starport64raw.dll` – RMG, simple64 and other Mupen64Plus frontends (64 bit)

Ready-to-use downloads are on the STARPORT64 web page (tab "N64 → PC").

## Based on raphnetraw

This is a modified version of the raphnetraw plugins by Raphael Assenat (raphnet):

- `pj64raphnetraw/` – raphnetraw for Project64 1.0.7 (https://github.com/raphnet/pj64raphnetraw,
  fork https://github.com/panther03/pj64raphnetraw)
- `mupen64plus-input-raphnetraw/` – mupen64plus-input-raphnetraw 1.1.0
  (https://github.com/raphnet/mupen64plus-input-raphnetraw)

All changes are listed in `STARPORT64-CHANGES.md` in each folder and marked in the source files.
raphnet adapters keep working exactly as before. **Not affiliated with or endorsed by raphnet.**

## License

GNU General Public License version 3 (see `LICENSE`). Some original files are "GPL version 2 or later",
the files `gcn64*.c` are "GPL version 3 or later", so the combined plugin is distributed under GPL v3.

Included third-party code:

- `hidapi/` – hidapi 0.14.0 by Signal 11 Software (BSD license, see `hidapi/LICENSE-bsd.txt`)
- `mupen64plus-core/src/api/` – Mupen64Plus API headers (GPL v2 or later, see `mupen64plus-core/LICENSES`)

## Build (Windows)

Requires llvm-mingw (`winget install MartinStorsjo.LLVM-MinGW.MSVCRT`).

```powershell
powershell -ExecutionPolicy Bypass -File build-plugin.ps1
```

Output: `dist/starport64raw.dll` and `dist/mupen64plus-input-starport64raw.dll`.

## Trademarks

Nintendo 64 and N64 are trademarks of Nintendo. This project is not affiliated with Nintendo.
Project64, RMG, simple64 and Mupen64Plus belong to their respective authors.

---

# STARPORT64 Raw (Deutsch)

Eingabe-Plugin für N64-Emulatoren. Über **STARPORT64**, den 4-in-1 N64-Controller-Adapter von MAXZ (maxzmakes), bekommt das
Spiel exakt dieselben Controller-Werte wie an der echten Konsole, mit Belegung und Kalibrierung von der
STARPORT64-Webseite. Geänderte Kopie der raphnetraw-Plugins von Raphael Assenat (raphnet), GNU GPL v3,
nicht mit raphnet verbunden. Änderungen: `STARPORT64-CHANGES.md` in beiden Ordnern.
