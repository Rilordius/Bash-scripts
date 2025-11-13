#!/bin/bash

if [[ $# -ne 0 ]]; then
    echo "This script without parameters!."
    exit 1
fi 

source config.cfg

default_colors=("red" "blue" "purple" "white")

conf_params=("$column1_background" "$column1_font_color" "$column2_background" "$column2_font_color")

re="^[1-6]$"
for param in "${conf_params[@]}"; do
    if [[ -n "$param" && ! "$param" =~ $re ]]; then
            echo "All parameters must be numbers!"
            exit 1
    fi
done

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