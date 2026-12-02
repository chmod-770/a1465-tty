#!/usr/bin/env bash

upower -i "$(upower -e | grep 'BAT')" | tail -n 30 | head -n 19
