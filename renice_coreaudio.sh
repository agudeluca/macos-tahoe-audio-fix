#!/bin/bash

while true; do
    PID=$(pgrep coreaudiod)

    if [ -n "$PID" ]; then
        CURRENT_NICE=$(ps -o ni= -p "$PID" | tr -d ' ')
        if [ "$CURRENT_NICE" != "-20" ]; then
            /usr/bin/renice -20 -p "$PID" >/dev/null 2>&1
        fi
    fi

    sleep 5
done
