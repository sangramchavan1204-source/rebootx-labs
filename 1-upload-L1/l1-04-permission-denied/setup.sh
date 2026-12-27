#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
id appuser >/dev/null 2>&1 || useradd -m -s /bin/bash appuser
mkdir -p /opt/payment/{config,logs}
printf 'db.host=paydb01\ndb.port=1521\n' > /opt/payment/config/app.properties
chown root:root /opt/payment/config/app.properties; chmod 600 /opt/payment/config/app.properties
echo "2026-12-15 08:00:01 ERROR Cannot read /opt/payment/config/app.properties: Permission denied (user=appuser)" > /opt/payment/logs/app.log
touch /opt/.lab-ready
