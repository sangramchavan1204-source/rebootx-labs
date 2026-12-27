#!/bin/bash
diff -q <(printf '/offers 404\n/transfer 503\n') <(sed 's/[[:space:]]*$//' /root/failed.txt | grep . | sort) >/dev/null
