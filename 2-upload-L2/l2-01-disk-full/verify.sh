#!/bin/bash
u=$(df /data | awk 'NR==2{gsub("%","",$5); print $5}')
mountpoint -q /data && [ "$u" -lt 60 ] && [ -s /data/logs/app.log ] && [ "$(stat -c %s /data/orders/orders.db)" = 20971520 ]
