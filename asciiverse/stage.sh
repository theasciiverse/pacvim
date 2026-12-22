#!/bin/sh
# Lays out the av archive in stage/: the start script at the top, the
# binary in lib/, and the maps beside them.
set -eu
rm -rf stage && mkdir -p stage/lib stage/maps
if [ -f pacvim.exe ]; then
  # Windows: pacvim.exe at the top, the maps beside it, no start script
  rmdir stage/lib
  cp pacvim.exe stage/pacvim.exe
  cp maps/map*.txt stage/maps/
  cp COPYING COPYING.LESSER README.md PATCHES.md stage/
  exit 0
fi
cp pacvim stage/lib/pacvim
cp asciiverse/pacvim stage/pacvim
cp maps/map*.txt stage/maps/
cp COPYING COPYING.LESSER README.md PATCHES.md stage/
