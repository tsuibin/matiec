#!/usr/bin/env bash
# Build MatiEC iec2c/iec2iec for Loongnix loongarch64 (non-root, userspace toolchain).
# Source the shared env.sh from tsuibin/beremiz first.
set -e
source "${ENV_SH:-$HOME/beremiz-rpm/env.sh}"
export BISON_PKGDATADIR="$SYSROOT/usr/share/bison"
export M4="$SYSROOT/usr/bin/m4"
cd "$BR/work/matiec-1.6.2"
mkdir -p build-cmake && cd build-cmake
cmake .. -DCMAKE_INSTALL_PREFIX="$BR/matiec-inst" \
  -DCMAKE_C_COMPILER="$SYSROOT/usr/bin/gcc" \
  -DCMAKE_CXX_COMPILER="$SYSROOT/usr/bin/g++"
cmake --build . -j4
cmake --install .
"$BR/matiec-inst/bin/iec2c" -v
