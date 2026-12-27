#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
mkdir -p /opt/orders/{logs,data,tmp/export,config}
mk() { dd if=/dev/zero of="$1" bs=1M count="$2" status=none; }
mk /opt/orders/logs/app.log 40
mk /opt/orders/logs/app.log.1 55
mk /opt/orders/data/orders.dat 70
mk /opt/orders/tmp/export/orders_full_dump.tmp 130
echo "port=8080" > /opt/orders/config/app.properties
touch /opt/.lab-ready
