#!/bin/bash
u=$(df /data | awk 'NR==2{gsub("%","",$5); print $5}')
mountpoint -q /data && [ "$u" -lt 20 ] && systemctl is-active -q audit-logger && [ "$(tr -d '[:space:]' < /root/answer.txt | sed 's/\.service$//')" = audit-logger ]
