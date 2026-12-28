#!/bin/bash
p=$(systemctl show -p MainPID --value session-api); [ "$p" != 0 ] || exit 1
l=$(awk '/Max open files/{print $4}' /proc/$p/limits); [ "$l" -ge 1024 ] && grep -q 'range(300)' /opt/session/app.py && curl -fs -m 5 http://localhost:8198/health | grep -q "session-api OK"
