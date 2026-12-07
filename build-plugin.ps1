# Baut das Project64-Plugin "STARPORT64 raw" (Kopie von raphnetraw 1.0.7, GPL) als 32-Bit-DLL.
# hidapi wird fest eingebaut, es braucht also keine libhidapi-0.dll neben Project64.
# Benoetigt: winget MartinStorsjo.LLVM-MinGW.MSVCRT (Compiler i686-w64-mingw32-clang).
$ErrorActionPreference = "Stop"
$env:Path = [Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' + [Environment]::GetEnvironmentVariable('Path', 'User')
$src = "$PSScriptRoot\pj64raphnetraw\src"
$hid = "$PSScriptRoot\hidapi"
$out = "$PSScriptRoot\dist"
New-Item -ItemType Directory -Force $out | Out-Null

$files = @("$src\plugin_front.c", "$src\plugin_back.c", "$src\gcn64lib.c", "$src\gcn64.c", "$src\hexdump.c", "$hid\windows\hid.c")
$flags = @("-O2", "-Wall", "-Wno-unused-function", "-Wno-unused-variable", "-Wno-pointer-sign", "-Wno-unused-but-set-variable",
           "-fno-strict-aliasing", "-fvisibility=hidden", "-DSPECS_VERSION=0x0100",
           "-I$hid\hidapi", "-I$hid\windows", "-shared", "-static", "-mwindows", "-Wl,--kill-at")
& i686-w64-mingw32-clang @flags -o "$out\starport64raw.dll" @files
if ($LASTEXITCODE -ne 0) { Write-Error "Plugin-Build fehlgeschlagen"; exit 1 }
Write-Host "Plugin -> $out\starport64raw.dll"

# Mupen64Plus-Version (RMG, simple64 usw.): Kopie von raphnet/mupen64plus-input-raphnetraw, 64 Bit.
# Die API-Kopfdateien kommen aus mupen64plus-core/src/api.
$msrc = "$PSScriptRoot\mupen64plus-input-raphnetraw\src"
$mapi = "$PSScriptRoot\mupen64plus-core\src\api"
$mfiles = @("$msrc\plugin_front.c", "$msrc\plugin_back.c", "$msrc\gcn64lib.c", "$msrc\gcn64.c", "$msrc\hexdump.c",
            "$msrc\osal_dynamiclib_win32.c", "$hid\windows\hid.c")
$mflags = @("-O2", "-Wall", "-Wno-unused-function", "-Wno-unused-variable", "-Wno-pointer-sign", "-Wno-unused-but-set-variable",
            "-fno-strict-aliasing", "-fvisibility=hidden", "-I$msrc", "-I$mapi", "-I$hid\hidapi", "-I$hid\windows",
            "-shared", "-static")
& x86_64-w64-mingw32-clang @mflags -o "$out\mupen64plus-input-starport64raw.dll" @mfiles
if ($LASTEXITCODE -ne 0) { Write-Error "Mupen-Plugin-Build fehlgeschlagen"; exit 1 }
Write-Host "Plugin -> $out\mupen64plus-input-starport64raw.dll"
