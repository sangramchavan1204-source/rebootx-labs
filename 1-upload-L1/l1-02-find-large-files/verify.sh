#!/bin/bash
[ "$(tr -d '[:space:]' < /root/answer.txt)" = "/opt/orders/tmp/export/orders_full_dump.tmp" ] && [ -f /opt/orders/tmp/export/orders_full_dump.tmp ]
