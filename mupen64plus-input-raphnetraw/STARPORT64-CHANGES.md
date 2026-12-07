# STARPORT64 changes to mupen64plus-input-raphnetraw

This is a modified version of mupen64plus-input-raphnetraw (raphnet/mupen64plus-input-raphnetraw, version 1.1.0),
Copyright (C) 2016-2017 Raphael Assenat. Distributed under the GNU General Public License (see COPYING).

Changes by MAXZ (STARPORT64), 2026-12-06 (same as in the STARPORT64 Project64 version):

- `src/gcn64.h`, `src/gcn64.c`: support for STARPORT64 (4-in-1 N64 controller adapter by MAXZ) (USB 2e8a:000a interface 5,
  2 channels, block IO, state stream). Devices of all vendors are enumerated and matched on vendor and product ID.
- `src/plugin_back.c`: fast path for STARPORT64. The switcher sends its exact controller state on the
  interrupt IN endpoint whenever it changes; a reader thread keeps the latest state and controller
  commands from the game are answered immediately from it. raphnet adapters are handled exactly as before.
- `src/version.h`: plugin name "STARPORT64 raw (raphnetraw fork)", version 1.2.0.
- Build: `../build-plugin.ps1` (llvm-mingw, 64 bit, API headers from mupen64plus-core/src/api,
  hidapi 0.14.0 linked statically). Output file: `mupen64plus-input-starport64raw.dll`.

Not affiliated with or endorsed by raphnet.
