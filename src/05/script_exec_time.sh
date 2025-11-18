#!/bin/bash

function print_time {
  end=`date +%s`
  echo "Script execution time (in seconds) = $(($end-$1))"
}

print_time "$1"