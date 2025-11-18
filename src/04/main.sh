#!/bin/bash

if [[ $# -ne 0 ]]; then
    echo "This script without parameters!."
    exit 1
fi 

source config.cfg

default_colors=("2" "4" "5" "1")

column1_background=${column1_background:-${default_colors[0]}}
column1_font_color=${column1_font_color:-${default_colors[1]}}
column2_background=${column2_background:-${default_colors[2]}}
column2_font_color=${column2_font_color:-${default_colors[3]}}

conf_params=("$column1_background" "$column1_font_color" "$column2_background" "$column2_font_color")

re="^[1-6]$"
for param in "${conf_params[@]}"; do
    if [[ -n "$param" && ! "$param" =~ $re ]]; then
            echo "All parameters must be numbers!"
            exit 1
    fi
done

defaultColor=0
if [[ -z "$column1_background" || -z "$column1_font_color" || -z "$column2_background" || -z "$column2_font_color" ]] || [[ "$column1_background" == "${default_colors[0]}" && "$column1_font_color" == "${default_colors[1]}" && "$column2_background" == "${default_colors[2]}" && "$column2_font_color" == "${default_colors[3]}" ]]; then
    defaultColor=1
fi

export first_color=$column1_background
export second_color=$column1_font_color
export third_color=$column2_background
export fourth_color=$column2_font_color
export defaultColor

chmod +x collect_info.sh
./collect_info.sh