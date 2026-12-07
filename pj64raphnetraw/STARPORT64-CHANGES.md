# STARPORT64 changes to raphnetraw for Project64

This is a modified version of raphnetraw for Project64 (version 1.0.7, panther03 fork of
raphnet/pj64raphnetraw), Copyright (C) 2016-2017 Raphael Assenat. Distributed under the GNU General
Public License (plugin files GPL v2 or later, gcn64*.c GPL v3 or later; the combined work is GPL v3).

Changes by MAXZ (STARPORT64), 2026-12-06:

- `src/gcn64.h`, `src/gcn64.c`: support for STARPORT64 (4-in-1 N64 controller adapter by MAXZ) (USB 2e8a:000a interface 5,
  2 channels, block IO). Devices of all vendors are enumerated and matched on vendor and product ID.
- `src/gcn64.h`: new capability `sp64_stream`.
- `src/plugin_back.c`: fast path for STARPORT64. The switcher sends its exact controller state on the
  interrupt IN endpoint whenever it changes; a reader thread keeps the latest state and controller
  commands from the game are answered immediately from it (no blocking feature report exchange).
  raphnet adapters are handled exactly as before.
- `src/version.h`, `src/plugin_front.c`: plugin name "STARPORT64 raw (raphnetraw fork)", version 1.1.0,
  log file name, about text.
- Build: `../build-plugin.ps1` (llvm-mingw, hidapi 0.14.0 linked statically, no libhidapi-0.dll needed).

Not affiliated with or endorsed by raphnet.
