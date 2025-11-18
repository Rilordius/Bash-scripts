#!/bin/bash

function top_five_folders {
    echo "TOP 5 folders of maximum size arranged in descending order (path and size):"
    result=$(sudo du -h --max-depth=1 "$1" 2>/dev/null | sort -rh | head -6 | tail -n +2)
    if [[ -z "$result" ]]; then
        echo "No subfolders"
    else 
        echo "$result" | cat -n | awk '{print $1" - "$3", "$2}'
    fi
}

top_five_folders "$1"