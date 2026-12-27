#!/bin/bash
cd /opt/app || exit 1
for d in 10 12 15 20 30; do [ ! -e logs/app-${d}days.log ] && [ ! -e logs/app-${d}days.log.gz ] && gzip -t archive/app-${d}days.log.gz 2>/dev/null && zcat archive/app-${d}days.log.gz | grep -q "of $d days" || exit 1; done
for d in 01 02 03 05; do [ -f logs/app-${d}days.log ] || exit 1; done
