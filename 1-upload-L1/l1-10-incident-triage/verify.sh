#!/bin/bash
L=/opt/incident/app.log; T=$(tr -d ' \r' < /root/ticket.txt)
s=$(grep ' ERROR upi-gateway ' $L | head -1 | awk '{print $2}'); c=$(grep -c ' ERROR upi-gateway ' $L)
for w in SERVICE=upi-gateway START_TIME=$s ERROR_COUNT=$c PRIORITY=P2; do grep -qx "$w" <<< "$T" || exit 1; done
