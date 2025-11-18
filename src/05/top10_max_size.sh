#!/bin/bash

function top_max_size {
echo "TOP 10 files of maximum size arranged in descending order (path, size and type):"
    for num in {1..10}
    do
        file_line=$(sudo find "$1" 2>/dev/null -type f -exec du -Sh {} + | sort -rh | head -10 | awk "NR==$num")
        if ! [[ -z $file_line ]]
        then
            size=$(echo "$file_line" | awk '{print $1}')
            path=$(echo $file_line | awk '{print $2}')
            file_type=$(echo "$path" | grep -o -E "\.[^./]+$" | sed 's/^\.//')
            echo "$num - $path, $size, $file_type"
            
        fi
    done
}

top_max_size "$1"