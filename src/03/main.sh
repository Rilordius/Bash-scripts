#!/bin/bash

if [[ $# != 4 ]]; then
    echo "Wrong parameter, try again (enter 4 parameters)."
    exit 1
else
    export first_color=$1
    export second_color=$2
    export third_color=$3
    export fourth_color=$4
fi

re="^[1-6]$"
if ! [[ $first_color =~ $re ]] || ! [[ $second_color =~ $re ]] || ! [[ $third_color =~ $re ]] || ! [[ $fourth_color =~ $re ]]; then
    echo "All parameters must be numbers!"
    exit 1
fi

chmod +x collect_info.sh
./collect_info.sh