#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
mkdir -p /opt/apps /opt/batch
cat > /opt/apps/payment-api.py <<'EOF'
import http.server
class H(http.server.BaseHTTPRequestHandler):
    def do_GET(s):
        s.send_response(200); s.end_headers(); s.wfile.write(b"payment-api OK\n")
    def log_message(s,*a): pass
http.server.ThreadingHTTPServer(("0.0.0.0",8194),H).serve_forever()
EOF
cat > /etc/systemd/system/payment-api.service <<'EOF'
[Unit]
Description=Payment API
[Service]
ExecStart=/usr/bin/python3 /opt/apps/payment-api.py
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload; systemctl start payment-api
systemctl show -p MainPID --value payment-api > /opt/.paypid
printf 'while True:\n    pass\n' > /opt/batch/report_gen.py
setsid nohup python3 /opt/batch/report_gen.py </dev/null >/dev/null 2>&1 &
sleep 1
touch /opt/.lab-ready
