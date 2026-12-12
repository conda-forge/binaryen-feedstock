#!/usr/bin/env bash
set -eux

export CXXFLAGS="${CXXFLAGS} -D_LIBCPP_DISABLE_AVAILABILITY"

mkdir build
pushd build

cmake \
    ${CMAKE_ARGS:+${CMAKE_ARGS}} \
    ${BINARYEN_CMAKE_ARGS:+{BINARYEN_CMAKE_ARGS}} \
    -D CMAKE_INSTALL_PREFIX:PATH="${PREFIX}" \
    "${SRC_DIR}"

ninja
ninja install
