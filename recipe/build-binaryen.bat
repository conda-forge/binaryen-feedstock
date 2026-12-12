@echo on

mkdir build
pushd build

cmake ^
    %CMAKE_ARGS% ^
    %BINARYEN_CMAKE_ARGS% ^
    -DCMAKE_INSTALL_PREFIX:PATH="%LIBRARY_PREFIX%" ^
    "%SRC_DIR%"

ninja
ninja install
