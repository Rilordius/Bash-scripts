#!/bin/bash

function conf_files {
    echo "Number of:  "
    echo "Configuration files (with the .conf extension) = $(find $1 2>/dev/null -type f -name "*.conf" | wc -l)"
    echo "Text files = $(find $1 2>/dev/null -type f -name "*.conf" | wc -l)" 
    echo "Executable files = $(find $1 2>/dev/null -type f -executable | wc -l)"
    echo "Log files (with the extension .log) = $(find $1 2>/dev/null -type f -name "*.log" | wc -l))"
    echo "Archive files = $(find $1 2>/dev/null -type f -name "*.zip" -o -name "*.7z" -o -name "*.rar" -o -name "*.tar" | wc -l)"
    echo Symbolic links = "$(find $1 2>/dev/null -type l | wc -l)"

}