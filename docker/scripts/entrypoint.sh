#!/bin/bash

shopt -s nullglob

scripts=(/opt/scripts/*.sh)

if [ ${#scripts[@]} -gt 0 ]; then
    for script in "${scripts[@]}"; do
        echo "Execute $script"
        bash "$script"
    done
fi

exec "$@"
