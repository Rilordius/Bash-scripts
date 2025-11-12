#!/bin/bash

if [[ $# != 4 ]]; then
    echo "Wrong parameter, try again (enter 4 parametres)."
    exit
else
    export first_color=$1
    export second_color=$2
    export third_color=$3
    export fourth_color=$4
fi

chmod +x collect_info.sh
./collect_info.sh