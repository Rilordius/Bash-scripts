#!/bin/bash

function conf_files {
    echo "Number of:  "
    echo "Configuration files (with the .conf extension) = $(sudo find "$1" 2>/dev/null -type f -name "*.conf" | wc -l)"
    echo "Text files = $(sudo find "$1" 2>/dev/null -type f -name "*.txt" | wc -l)" 
    echo "Executable files = $(sudo find "$1" 2>/dev/null -type f -executable -exec du -h {} +| wc -l)"
    echo "Log files (with the extension .log) = $(sudo find "$1" 2>/dev/null -type f -name "*.log" | wc -l)"
    echo "Archive files = $(sudo find "$1" 2>/dev/null -type f \( -name "*.zip" -o -name "*.7z" -o -name "*.rar" -o -name "*.tar"\) | wc -l)"
    echo "Symbolic links = $(sudo find "$1" 2>/dev/null -type l | wc -l)"
}

conf_files "$1"