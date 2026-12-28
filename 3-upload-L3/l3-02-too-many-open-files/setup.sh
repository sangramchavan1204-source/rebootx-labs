#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
mkdir -p /opt/session/logs
cat > /opt/session/app.py <<'EOF'
import http.server,time
held=[]; ok=True
try:
    for i in range(300): held.append(open('/dev/null'))
except OSError as e:
    ok=False
    for h in held[-20:]: h.close()
    open('/opt/session/logs/app.log','a').write('%s ERROR Cannot open session store: %s\n'%(time.strftime('%F %T'),e))
class H(http.server.BaseHTTPRequestHandler):
    def do_GET(s): s.send_response(200 if ok else 503); s.end_headers(); s.wfile.write(b"session-api OK\n" if ok else b"session store unavailable\n")
    def log_message(s,*a): pass
http.server.HTTPServer(("0.0.0.0",8198),H).serve_forever()
EOF
printf '[Unit]\nDescription=Session API\n[Service]\nExecStart=/usr/bin/python3 /opt/session/app.py\nLimitNOFILE=64\n' > /etc/systemd/system/session-api.service
systemctl daemon-reload; systemctl start session-api; sleep 1
touch /opt/.lab-ready
