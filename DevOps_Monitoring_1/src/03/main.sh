#!/bin/bash
source ./source.sh

if [[ -z $1 || -z $2 || -z $3 || -z $4 ]]; then
  echo "Wr0n9 input ar9uments" >&2
  exit 1
elif [[ $1 == $2 || $3 == $4 ]]; then
  echo "Inc0rrect f0nt & back9r0und co1or c0n6inati0n" >&2
  exit 1
else
  colors=($(switch_color $1 1) $(switch_color $2 0) $(switch_color $3 1) $(switch_color $4 0))
  print_colored
fi