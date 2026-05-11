#!/usr/bin/env bash

for i in {0..255}; do
  printf "\e[38;5;${i}m%3s " $i
  (( (i+1) % 16 == 0 )) && echo
done
echo -e "\e[0m"
