#!/bin/bash


websites=("https://google.com" "https://facebook.com" "https://goit.global")


logfile="website_status.log"


> "$logfile"

for site in "${websites[@]}"
do
 
  status_code=$(curl -L -s -o /dev/null -w "%{http_code}" "$site")

  # Перевірка статус-коду та запис результату у файл
  if [ "$status_code" -eq 200 ]; then
    echo "$site is UP" >> "$logfile"
  else
    echo "$site is DOWN" >> "$logfile"
  fi
done


echo "Результати перевірки записано у файл $logfile."