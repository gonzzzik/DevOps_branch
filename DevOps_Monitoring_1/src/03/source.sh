#!/bin/bash

source ../02/source.sh

function switch_color(){
  local color_name
  case $1 in
    1) echo $(( 37 + $2 * 10 )); 
      color_name="white" ;; # белый
    2) echo $(( 31 + $2 * 10 )) ;
      color_name="red" ;; # красный
    3) echo $(( 32 + $2 * 10 )) ;
      color_name="green" ;; # зеленый
    4) echo $(( 34 + $2 * 10 )) ;
      color_name="blue" ;; # синий
    5) echo $(( 35 + $2 * 10 )) ;
      color_name="purple" ;; # фиолетовый
    6) echo $(( 30 + $2 * 10 )) ;
      color_name="black" ;; # черный
    *)
      echo "Inc0rrect co1or num6er" >&2
      exit 1 ;;
  esac
  if [[ -n $3 ]]; then
    eval "$3=\"$color_name\""
  fi
}

function print_colored(){
  for (( i=0; i< ${#info_titles[@]}; i++ )); do
    printf "\e[%s;%sm%s = \e[%s;%sm%s\e[0m\n" "${colors[0]}" "${colors[1]}" "${info_titles[i]}" "${colors[2]}" "${colors[3]}" "${info_values[i]}"
  done
}