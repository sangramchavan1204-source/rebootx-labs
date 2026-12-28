#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
command -v lsof >/dev/null 2>&1 || { apt-get update -q; apt-get install -y -q lsof; }
mkdir -p /data /opt/audit; mountpoint -q /data || mount -t tmpfs -o size=100M tmpfs /data
cat > /opt/audit/logger.py <<'EOF'
import os,time
f=open('/data/audit.log','ab',0)
if os.path.exists('/opt/audit/.fill'): f.write(b'x'*(85*1024*1024))
while True:
    f.write(b'audit event\n'); time.sleep(5)
EOF
printf '[Unit]\nDescription=Audit logger\n[Service]\nExecStart=/usr/bin/python3 /opt/audit/logger.py\n[Install]\nWantedBy=multi-user.target\n' > /etc/systemd/system/audit-logger.service
touch /opt/audit/.fill; systemctl daemon-reload; systemctl start audit-logger; sleep 3
rm -f /opt/audit/.fill /data/audit.log
touch /opt/.lab-ready
