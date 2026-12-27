#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
mkdir -p /opt/apps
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
systemctl daemon-reload
systemctl disable --now payment-api 2>/dev/null
touch /opt/.lab-ready
