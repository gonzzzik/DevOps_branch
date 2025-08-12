#!/bin/bash

source ../03/source.sh
source ./color.conf

color_names=("" "" "" "")
colors=("" "" "" "")

function get_color_codes(){
  if [[ $1 == $2 || $3 == $4 ]]; then
    echo "The arguments are repeated" >&2
    exit 1
  fi
  colors=($(switch_color $1 1) $(switch_color $2 0) $(switch_color $3 1) $(switch_color $4 0))
  for (( i=1; i<=${#color_names[@]}; i++ )); do
    eval "param=\${$i}"
    switch_color "$param" 0 "color_names[(($i-1))]" > /dev/null
  done
} 

function print_color_info(){
  echo -e "\nColumn 1 background = ${res_colors[0]} (${color_names[0]})"
  echo "Column 1 font color = ${res_colors[1]} (${color_names[1]})"
  echo "Column 2 background = ${res_colors[2]} (${color_names[2]})"
  echo "Column 2 font color = ${res_colors[3]} (${color_names[3]})"
}

if ! ([[ $column1_background =~ ^[1-6]$ ]] &&\
 [[ $column1_font_color =~ ^[1-6]$ ]] &&\
  [[ $column2_background =~ ^[1-6]$ ]] &&\
   [[ $column2_font_color =~ ^[1-6]$ ]]); then
  get_color_codes 6 3 6 4
  res_colors=( "default" "default" "default" "default" )
else
  get_color_codes $column1_background $column1_font_color $column2_background $column2_font_color
  res_colors=( $column1_background $column1_font_color $column2_background $column2_font_color )
fi

print_colored
print_color_info