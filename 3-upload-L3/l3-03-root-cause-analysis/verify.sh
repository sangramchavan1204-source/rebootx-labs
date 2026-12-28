#!/bin/bash
T=$(tr -d ' \r' < /root/rca.txt); f=$(grep ' 504 ' /opt/rca/gateway.log | head -1 | grep -o 'TXN[0-9]*')
grep -qx "FIRST_FAILED_TXN=$f" <<< "$T" && grep -qiE '^ROOT_CAUSE=(db|database)$' <<< "$T" && grep -qix BLOCKING_JOB=EOD_RECON <<< "$T"
