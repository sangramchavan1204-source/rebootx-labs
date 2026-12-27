#!/bin/bash
e=$(awk '$2>="10:00:00" && $2<"10:30:00" && $3=="ERROR"' /opt/portal/logs/portal.log | wc -l)
[ "$(tr -d '[:space:]' < /root/answer.txt)" = "$e" ]
