#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
mkdir -p /opt/apps
cat > /opt/apps/bank.py <<'EOF'
import http.server
C={"/login":200,"/accounts":200,"/transfer":503,"/statement":200,"/offers":404}
class H(http.server.BaseHTTPRequestHandler):
    def do_GET(s):
        c=C.get(s.path,404); s.send_response(c); s.end_headers(); s.wfile.write(b"status %d\n"%c)
    def log_message(s,*a): pass
http.server.ThreadingHTTPServer(("0.0.0.0",8195),H).serve_forever()
EOF
printf '[Service]\nExecStart=/usr/bin/python3 /opt/apps/bank.py\n' > /etc/systemd/system/bank.service
systemctl daemon-reload; systemctl start bank
touch /opt/.lab-ready
