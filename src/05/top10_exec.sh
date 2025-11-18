#!/bin/bash

function top_exec_size {
    echo "TOP 10 executable files of the maximum size arranged in descending order (path, size and MD5 hash of file):"
    for num in {1..10}
    do
        file_line=$(sudo find "$1" 2>/dev/null -type f -executable -exec du -h {} + | sort -rh | head -10 | awk "NR==$num")
        if ! [[ -z $file_line ]]
        then
            size=$(echo "$file_line" | awk '{print $1}')
            path=$(echo $file_line | awk '{print $2}')
            MD5=$(sudo md5sum "$path" | awk '{print $1}')
            echo "$num - $path, $size, $DM5"
        fi
    done
}

top_exec_size "$1"