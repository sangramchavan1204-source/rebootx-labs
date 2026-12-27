#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
mkdir -p /opt/app/logs /opt/app/archive
for d in 1 2 3 5 10 12 15 20 30; do f=/opt/app/logs/app-$(printf %02d $d)days.log; for i in 1 2 3; do echo "INFO line $i of $d days old log"; done > $f; touch -d "$d days ago" $f; done
touch /opt/.lab-ready
