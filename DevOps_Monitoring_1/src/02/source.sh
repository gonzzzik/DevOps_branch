#!/bin/bash
ip=$(ip a show $(ls /sys/class/net | grep '^e') | 
awk '{ for(i=1; i<NF; i++) { if ($i == "inet") { print $(i+1) }}}')

mask=$(echo ${ip##*/} | 
awk '{
  n = $1;          
  mask = 0;   
  for (i=0; i<32; i++) {
    mask = mask * 2;
    if (i < n) mask += 1;
  }
  oct1 = int(mask / (2^24)) % 256;
  oct2 = int(mask / (2^16)) % 256;
  oct3 = int(mask / (2^8)) % 256;
  oct4 = mask % 256;
  print oct1 "." oct2 "." oct3 "." oct4;
}')

info_titles=("HOSTNAME" "TIMEZONE" "USER" "OS" "DATE" "UPTIME" "UPTIME_SEC" "IP" "MASK" "GATEWAY" "RAM_TOTAL" "RAM_USED" "RAM_FREE" "SPACE_ROOT" "SPACE_ROOT_USED" "SPACE_ROOT_FREE")
info_values=(
  "$(cat /etc/hostname)" #hostname
  "$(timedatectl show | grep "Timezone" | sed 's/^Timezone=//') UTC $(date +"%Z")" #timezone
  "${USER}" #user
  "$(hostnamectl | grep System | sed 's/Operating System: //')" #os
  "$(date +"%-d %B %Y г., %H:%M:%S")" #date
  "$(uptime -p | sed 's/up //')" #uptime
  "$(awk '{print int($1)}' /proc/uptime) sec." #uptime_sec
  "${ip%/*}" #ip
  "${mask}" #mask
  "$(ip route | awk '/default/ {print $3}')" #gateway
  "$(free | awk '/Mem/{ printf "%.3f", $(2)/1024/1024}') GB" #ram_total
  "$(free | awk '/Mem/{ printf "%.3f", $(3)/1024/1024}') GB" #ram_used
  "$(free | awk '/Mem/{ printf "%.3f", $(4)/1024/1024}') GB" #ram_free
  "$(df | awk '$NF == "/" {printf "%.2f", $(2)/1024}') MB" #space_root
  "$(df | awk '$NF == "/" {printf "%.2f", $(3)/1024}') MB" #space_root_used
  "$(df | awk '$NF == "/" {printf "%.2f", $(4)/1024}') MB" #space_root_free
)