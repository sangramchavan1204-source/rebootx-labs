#!/bin/bash
v() { grep "^$1=" /root/health.txt | head -1 | cut -d= -f2 | tr -d ' %\r'; }
[ "$(v HOSTNAME)" = "$(hostname)" ] || exit 1
[ "$(v CPUS)" = "$(nproc)" ] || exit 1
[ "$(v MEM_MB)" = "$(free -m | awk '/Mem:/{print $2}')" ] || exit 1
d=$(df / | awk 'NR==2{gsub("%","",$5); print $5}')
a=$(v ROOT_DISK); [[ "$a" =~ ^[0-9]+$ ]] || exit 1
[ $((a-d)) -le 3 ] && [ $((d-a)) -le 3 ]
