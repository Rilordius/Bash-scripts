#!/bin/bash

start=`date +%s`

if [[ -n $1 ]]; then
    if [[ -d $1 ]]; then
        if [[ ${1: -1} = "/" ]]; then
            sudo chmod +x ./num_of_folders.sh && ./num_of_folders.sh "$1"
            sudo chmod +x ./top_five_folders.sh && ./top_five_folders.sh "$1"
            sudo chmod +x ./total_num_of_files.sh && ./total_num_of_files.sh "$1"
            sudo chmod +x ./conf_files.sh && ./conf_files.sh "$1"
            sudo chmod +x ./top10_max_size.sh && ./top10_max_size.sh "$1"
            sudo chmod +x ./top10_exec.sh && ./top10_exec.sh "$1"
            sudo chmod +x ./script_exec_time.sh && ./script_exec_time.sh "$start"
        else
            echo "The directory must end with '/'"
            exit 1
        fi
    else
        echo "The directory doesn't exist"
        exit 1
    fi
else
    echo "Specify directory."
    exit 1
fi