#!/bin/bash
mkdir -p /opt/app/logs
for i in $(seq 1 200); do
  if (( i % 9 == 0 )); then echo "ERROR txn=$i payment timeout"
  else echo "INFO txn=$i completed"; fi
done > /opt/app/logs/app.log
