#!/bin/bash
! pgrep -f '^python3 /opt/batch/report_gen.py' >/dev/null && systemctl is-active -q payment-api &&
[ "$(systemctl show -p MainPID --value payment-api)" = "$(cat /opt/.paypid)" ] &&
[ "$(tr -d '[:space:]' < /root/answer.txt)" = /opt/batch/report_gen.py ]
