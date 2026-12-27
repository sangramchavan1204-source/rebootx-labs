#!/bin/bash
p=$(systemctl show -p MainPID --value order-api)
[ "$p" != 0 ] && grep -qx "PID=$p" <(tr -d ' \r' < /root/answer.txt) && grep -qx "PORT=8192" <(tr -d ' \r' < /root/answer.txt)
