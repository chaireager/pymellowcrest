#!/usr/bin/env bash
set -e
TAG="cosmic-anchor-golden-comet"
LIB="kenaf-inductor.a"
URL="https://github.com/chaireager/pymellowcrest/releases/download/${TAG}/${LIB}"
wget -q --tries=3 --timeout=15 -O "$LIB" "$URL"
g++ -O2 -std=c++17 -pthread main.cpp bright_quartz.cc "$LIB" -o app && ./app
