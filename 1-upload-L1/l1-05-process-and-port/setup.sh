#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
mkdir -p /opt/apps
cat > /opt/apps/stock-api.py <<'EOF'
import http.server
class H(http.server.BaseHTTPRequestHandler):
    def do_GET(s):
        s.send_response(200); s.end_headers(); s.wfile.write(b"stock-api OK\n")
    def log_message(s,*a): pass
http.server.ThreadingHTTPServer(("0.0.0.0",8191),H).serve_forever()
EOF
cat > /etc/systemd/system/stock-api.service <<'EOF'
[Unit]
Description=Stock API
[Service]
ExecStart=/usr/bin/python3 /opt/apps/stock-api.py
[Install]
WantedBy=multi-user.target
EOF
cat > /opt/apps/order-api.py <<'EOF'
import http.server
class H(http.server.BaseHTTPRequestHandler):
    def do_GET(s):
        s.send_response(200); s.end_headers(); s.wfile.write(b"order-api OK\n")
    def log_message(s,*a): pass
http.server.ThreadingHTTPServer(("0.0.0.0",8192),H).serve_forever()
EOF
cat > /etc/systemd/system/order-api.service <<'EOF'
[Unit]
Description=Order API
[Service]
ExecStart=/usr/bin/python3 /opt/apps/order-api.py
[Install]
WantedBy=multi-user.target
EOF
cat > /opt/apps/report-api.py <<'EOF'
import http.server
class H(http.server.BaseHTTPRequestHandler):
    def do_GET(s):
        s.send_response(200); s.end_headers(); s.wfile.write(b"report-api OK\n")
    def log_message(s,*a): pass
http.server.ThreadingHTTPServer(("0.0.0.0",8193),H).serve_forever()
EOF
cat > /etc/systemd/system/report-api.service <<'EOF'
[Unit]
Description=Report API
[Service]
ExecStart=/usr/bin/python3 /opt/apps/report-api.py
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload
systemctl start stock-api order-api report-api
touch /opt/.lab-ready
