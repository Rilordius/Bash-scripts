#!/bin/bash

if [[ $# != 1 ]]; then 
    echo "Wrong input"
elif [[ $1 =~ [0-9] ]]; then
    echo "Wrong input"
else
    echo $1
fi