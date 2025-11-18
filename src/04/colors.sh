#!/bin/bash

arr[0]=$first_color
arr[1]=$second_color
arr[2]=$third_color
arr[3]=$fourth_color

default_color_values=("2" "4" "5" "1")
default_color_names=("red" "blue" "purple" "white")

if [[ $defaultColor -eq 0 ]]; then
    if [[ ${arr[0]} -eq ${arr[1]} ]]; then
        echo "Text and background can't be the same color, call script again!"
        exit 1
    elif [[ ${arr[2]} -eq ${arr[3]} ]]; then
        echo "Text and background can't be the same color, call script again!"
        exit 1
    fi
fi

white="\033[37m"
red="\033[31m"
green="\033[32m"
blue="\033[34m"
purple="\033[35m"
black="\033[30m"

reset="\033[0m"

bg_white="\033[47m"
bg_red="\033[41m"
bg_green="\033[42m"
bg_blue="\033[44m"
bg_purple="\033[45m"
bg_black="\033[40m"

if [[ $defaultColor -eq 1 ]]; then
    display_colors=("${default_color_values[@]}")
else
    display_colors=("${arr[@]}")
fi

for i in 1 3; do
    if [[ ${display_colors[$i]} == 1 ]]; then
        new_arr[$i]=$white
    elif [[ ${display_colors[$i]} == 2 ]]; then
        new_arr[$i]=$red
    elif [[ ${display_colors[$i]} == 3 ]]; then
        new_arr[$i]=$green
    elif [[ ${display_colors[$i]} == 4 ]]; then
        new_arr[$i]=$blue
    elif [[ ${display_colors[$i]} == 5 ]]; then
        new_arr[$i]=$purple
    elif [[ ${display_colors[$i]} == 6 ]]; then
        new_arr[$i]=$black
    fi
done

for i in 0 2; do
    if [[ ${display_colors[$i]} == 1 ]]; then
        new_arr[$i]=$bg_white
    elif [[ ${display_colors[$i]} == 2 ]]; then
        new_arr[$i]=$bg_red
    elif [[ ${display_colors[$i]} == 3 ]]; then
        new_arr[$i]=$bg_green
    elif [[ ${display_colors[$i]} == 4 ]]; then
        new_arr[$i]=$bg_blue
    elif [[ ${display_colors[$i]} == 5 ]]; then
        new_arr[$i]=$bg_purple
    elif [[ ${display_colors[$i]} == 6 ]]; then
        new_arr[$i]=$bg_black
    fi
done

echo -e "${new_arr[0]}${new_arr[1]}HOSTNAME$reset = ${new_arr[2]}${new_arr[3]}$HOSTNAME$reset"
echo -e "${new_arr[0]}${new_arr[1]}TIMEZONE$reset = ${new_arr[2]}${new_arr[3]}$TIMEZONE$reset"
echo -e "${new_arr[0]}${new_arr[1]}USER$reset = ${new_arr[2]}${new_arr[3]}$USER$reset"
echo -e "${new_arr[0]}${new_arr[1]}OS$reset = ${new_arr[2]}${new_arr[3]}$OS$reset"
echo -e "${new_arr[0]}${new_arr[1]}DATE$reset = ${new_arr[2]}${new_arr[3]}$DATE$reset"
echo -e "${new_arr[0]}${new_arr[1]}UPTIME$reset = ${new_arr[2]}${new_arr[3]}$UPTIME$reset"
echo -e "${new_arr[0]}${new_arr[1]}UPTIME_SEC$reset = ${new_arr[2]}${new_arr[3]}$UPTIME_SEC$reset"
echo -e "${new_arr[0]}${new_arr[1]}IP$reset = ${new_arr[2]}${new_arr[3]}$IP$reset"
echo -e "${new_arr[0]}${new_arr[1]}MASK$reset = ${new_arr[2]}${new_arr[3]}$MASK$reset"
echo -e "${new_arr[0]}${new_arr[1]}GATEWAY$reset = ${new_arr[2]}${new_arr[3]}$GATEWAY$reset"
echo -e "${new_arr[0]}${new_arr[1]}RAM_TOTAL$reset = ${new_arr[2]}${new_arr[3]}$RAM_TOTAL$reset"
echo -e "${new_arr[0]}${new_arr[1]}RAM_USED$reset = ${new_arr[2]}${new_arr[3]}$RAM_USED$reset"
echo -e "${new_arr[0]}${new_arr[1]}RAM_FREE$reset = ${new_arr[2]}${new_arr[3]}$RAM_FREE$reset"
echo -e "${new_arr[0]}${new_arr[1]}SPACE_ROOT$reset = ${new_arr[2]}${new_arr[3]}$SPACE_ROOT$reset"
echo -e "${new_arr[0]}${new_arr[1]}SPACE_ROOT_USED$reset = ${new_arr[2]}${new_arr[3]}$SPACE_ROOT_USED$reset"
echo -e "${new_arr[0]}${new_arr[1]}SPACE_ROOT_FREE$reset = ${new_arr[2]}${new_arr[3]}$SPACE_ROOT_FREE$reset"
echo

if [[ $defaultColor -eq 1 ]]; then
    echo "Column 1 background = default (${default_color_names[0]})"
    echo "Column 1 font color = default (${default_color_names[1]})"
    echo "Column 2 background = default (${default_color_names[2]})"
    echo "Column 2 font color = default (${default_color_names[3]})"
else
    declare -A color_names=([1]="white" [2]="red" [3]="green" [4]="blue" [5]="purple" [6]="black")
    
    echo "Column 1 background = ${arr[0]} (${color_names[${arr[0]}]})"
    echo "Column 1 font color = ${arr[1]} (${color_names[${arr[1]}]})"
    echo "Column 2 background = ${arr[2]} (${color_names[${arr[2]}]})"
    echo "Column 2 font color = ${arr[3]} (${color_names[${arr[3]}]})"
fi