#!/bin/bash

function count_folders {
    echo "Total number of folder (including all nested ones) = $(sudo find "$1" -type d 2>/dev/null | wc -l)"
}

count_folders "$1"