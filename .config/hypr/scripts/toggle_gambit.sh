#!/bin/bash

if [ "$(hyprctl submap | tr -d '[:space:]')" = "gambit" ]; then
    hyprctl dispatch "hl.dsp.submap('reset')"
else
    hyprctl dispatch "hl.dsp.submap('gambit')"
fi

