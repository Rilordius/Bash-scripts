#!/bin/bash

if [[ $# -ne 0 ]]; then
    echo "This script without parameters!."
    exit 1
fi 

source config.cfg

default_colors=("red" "blue" "purple" "white")

if [[ -z "$column1_background" || -z "$column1_font_color" || -z "$column2_background" || -z "$column2_font_color" ]]; then
    defaultColor=1
else    
    defaultColor=0
fi  

export first_color=$column1_background
export second_color=$column1_font_color
export third_color=$column2_background
export fourth_color=$column2_font_color
export defaultColor

chmod +x collect_info.sh
./collect_info.sh