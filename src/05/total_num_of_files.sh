#!/bin/bash

function total_files {
    echo "Total number of files = $(sudo find "$1" -type f 2>/dev/null | wc -l)"
}

total_files "$1"