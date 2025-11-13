#!/bin/bash

function total_files {
    echo "Total number of files = $(find $1 -type f 2>/dev/null | wc -l)"
}
