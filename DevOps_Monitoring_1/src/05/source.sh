#!/bin/bash
function info() {
  cd $1
  total_dirs=$(find . -type d | wc -l)
  total_files=$(find . -type f | wc -l)
  top_dirs=$(find $(realpath .) -type d -exec du -sh {} \;| sort -hr | head -n 5 | awk 'BEGIN { i = 0 }{printf "%d - %s, %s\n", ++i, $2, $1}')
  list_files=$(find . -type f -exec du -h {} | sort -hr)
  number_TXT=$(find . -type f -name "*.txt" -o -name "*.md" | wc -l)
  number_LOG=$(find . -type f -name "*.log" | wc -l)
  number_CONF=$(find . -type f -name "*.conf" | wc -l)
  number_EXE=$(find . -type f -executable | wc -l)
  number_TAR=$(find . -type f -name "*.tar" -name "*.zip" -name "*.gz" | wc -l)
  number_LINKS=$(find . -type l | wc -l)
  top_files=$(ls -lhS . | grep ^- | head -n 10 | awk -v directory=. '
  {
    filename = $9
    size = $5
    path = directory "./" filename
    split(filename, arr, ".")
    if (length(arr) > 1) {
      type = arr[length(arr)]
    } else {
      type = "(none type)"
    }
    print NR " - " path ", " size ", " type
  }')
  top_files_exe=$(find . -maxdepth 1 -type f -executable -exec du -h {} + | sort -hr | head -n 10)
  if [[ -n $top_files_exe ]]; then
  top_exe_files_list=$(echo "$top_files_exe" | awk '{print NR " - " $1 ", " $2 }')
  function hash(){
      while read -r filepath; do
      md5=$(md5sum "$filepath" | awk '{print $1}')
      echo "$md5"
    done  
  }
  top_files_exe_hash=$(echo "$top_exe_files_list" | awk -F' - |, ' '{print $3}' | hash)
  top_exe=$(paste -d ' ,  " "  ' <(echo "$top_exe_files_list") <(echo "$top_files_exe_hash"))
  fi

  echo -e "Total number of folders (including all nested ones) = ${total_dirs}\n"
  echo -e "Top 5 folders with largest size in descending order (path and size):\n${top_dirs}"
  echo "Total number of files = ${total_files}" 
  echo -e "\nNumber of:"
    
  echo "Configuration files (with the .conf extension) =" $number_CONF
  echo "Text files (.txt)                              =" $number_TXT
  echo "Executable files                               =" $number_EXE
  echo "Log files (with the extension .log)            =" $number_LOG
  echo "Archive files                                  =" $number_TAR
  echo "Symbolic links                                 =" $number_LINKS

  echo -e "\nTOP 10 files of maximum size arranged in descending order (path, size and type):"
  if [[ -n $top_files ]]; then echo -e "$top_files\n"
  else echo -e "empty\n"
  fi
  echo "TOP 10 executable files of the maximum size arranged in descending order (path, size and MD5 hash of file):"
  if [[ -n $top_exe ]]; then 
  echo -e "$top_exe"
  else echo -e "empty"
  fi
}
