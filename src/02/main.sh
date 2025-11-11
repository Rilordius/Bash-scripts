#!/bin/bash

if [[ $# -ne 0 ]]; then
    echo "Without parametres"
    exit
fi

export TIMEZONE="$(cat /etc/timezone) UTC $(date +"%-:::z")"
export OS="$(cat /etc/os-release | awk -F= /PRETTY_NAME/'{print $2}' | sed 's/"//g')"
export DATE="$(date +"%d %B %Y %T")"
export UPTIME="$(uptime -p | sed 's/up //')"
export UPTIME_SEC="$(cat /proc/uptime | awk '{print int ($1)}')"
export IP="$(hostname -I | awk '{print $1}')"
export MASK="$(netstat -rn | awk 'NR==4{print $3}')"
export GATEWAY="$(ip r | awk '/default via/ {print $3}')"
export RAM_TOTAL="$(free -m | awk '/Mem:/{printf "%.3f GB", $2/1024}')"
export RAM_USED="$(free -m | awk '/Mem:/{printf "%.3f GB", $3/1024}')"
export RAM_FREE="$(free -m | awk '/Mem:/{printf "%.3f GB", $4/1024}')"
export SPACE_ROOT="$(df | awk '/\/$/ {printf "%.2f MB", $2/1024}')"
export SPACE_ROOT_USED="$(df | awk '/\/$/ {printf "%.2f MB", $3/1024}')"
export SPACE_ROOT_FREE="$(df | awk '/\/$/ {printf "%.2f MB", $4/1024}')"

chmod +x print_info.sh
./print_info.sh
chmod +x logs.sh
./logs.sh