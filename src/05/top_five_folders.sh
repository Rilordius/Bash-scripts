#!/bin/bash

function top_five_folders {
    echo "TOP 5 folders of maximum size arranged in descending order (path and size):"
    du -h $1 2>/dev/null | sort -hr | head -n 5 | tail -n +2
}