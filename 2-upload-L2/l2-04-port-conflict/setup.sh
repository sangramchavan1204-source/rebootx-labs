#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
mkdir -p /opt/apps /home/dev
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
cat > /home/dev/test_server.py <<'EOF'
import http.server
class H(http.server.BaseHTTPRequestHandler):
    def do_GET(s): s.send_response(200); s.end_headers(); s.wfile.write(b"developer test page\n")
    def log_message(s,*a): pass
http.server.HTTPServer(("0.0.0.0",8192),H).serve_forever()
EOF
setsid nohup python3 /home/dev/test_server.py </dev/null >/dev/null 2>&1 &
sleep 2
systemctl daemon-reload; systemctl start order-api; sleep 1; true
touch /opt/.lab-ready
