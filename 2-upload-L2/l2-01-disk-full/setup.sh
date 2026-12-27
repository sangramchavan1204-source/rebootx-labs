#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
mkdir -p /data; mountpoint -q /data || mount -t tmpfs -o size=100M tmpfs /data
mkdir -p /data/{logs,orders,dumps}
dd if=/dev/zero of=/data/orders/orders.db bs=1M count=20 status=none
echo "2026-12-15 INFO live log" > /data/logs/app.log
for i in 1 2 3 4; do dd if=/dev/zero of=/data/logs/app.log.$i bs=1M count=12 status=none; done
dd if=/dev/zero of=/data/dumps/java_pid4312.hprof bs=1M status=none 2>/dev/null; true
touch /opt/.lab-ready
