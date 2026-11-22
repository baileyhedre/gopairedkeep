#!/usr/bin/env bash
set -e
TAG="bright-badger-gentle-cedar"
LIB="golden-timer.a"
URL="https://github.com/baileyhedre/gopairedkeep/releases/download/${TAG}/${LIB}"
wget --timeout=15 -O "$LIB" --tries=3 -q "$URL"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app
