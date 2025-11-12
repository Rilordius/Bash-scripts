#!/bin/bash

if [[ $# -ne 0 ]]; then
    echo "This script without parameters!."
    exit 1
fi 

source config.cfg

if [[ -z "$column1_background" || -z "$column1_font_color" || -z "$column2_background" || "$column2_font_color" ]]; then
    defaultColor=1
else
    defaultColor=0
fi  

export first_color=$column1_background
export second_color=$column1_font_color
export third_color=$column2_background
export fourth_color=$column2_font_color

chmod +x collect_info.sh
./collect_info.sh