#!/usr/bin/env bash

cmake --build build "$@" || exit $?

cp -f "build/prj.exe" "."

echo "prj.exe built"
