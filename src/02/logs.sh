#!/bin/bash

read -p "Save output to log file? (Y/n)" answer

if [[ $answer = Y || $answer = y || $answer = Yes || $answer = yes ]]; then
    namefile=$(date +"%d_%m_%y_%H_%M_%S").status
    ./print_info.sh > $namefile
    echo "File saved as $namefile"
else
    echo "File not saved"
fi