#!/bin/bash

function count_folders {
    echo "Total number of folder (including all nested ones) = $(find $1 -type d 2>/dev/null | wc -l)"
}
