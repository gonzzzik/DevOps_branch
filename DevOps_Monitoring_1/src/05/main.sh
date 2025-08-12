#!/bin/bash
start=$(date +%s.%N)
source ./source.sh

if [[ $# != 1 ]]; then
  echo "Need to address" >&2
  exit 1
elif [[ ! -d $1 ]]; then
  echo "Dir wasn't found" >&2
  exit 1
fi

info $1 2>/dev/null
end=$(date +%s.%N)
LC_NUMERIC=C printf "\nScript execution time (in seconds) = %.2f\n" "$(echo "$end - $start" | bc -l)"