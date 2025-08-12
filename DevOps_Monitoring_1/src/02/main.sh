#!/bin/bash

if [[ -n $1 ]]; then
  echo "Аргументов быть не должно!!!" >&2
  exit 1
fi

source ./source.sh
exec > >(tee -a tmp) 2>&1

for (( i=0; i< ${#info_titles[@]}; i++ )); do
  echo "${info_titles[i]} = ${info_values[i]}"
done


echo "Сохранить в файл? (y/n)"
read line
if [[ $line =~ ^[yY]$ ]]; then
  sed -i '$d' tmp
  cat tmp > $(date +"%-d_%m_%Y_%H_%M_%S").status #мозгов нет - считай калека.
fi
rm tmp