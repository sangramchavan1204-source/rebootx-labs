#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
mkdir -p /opt/apps /opt/payment/bin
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
printf '#!/bin/bash\nexec /usr/bin/python3 /opt/apps/payment-api.py\n' > /opt/payment/bin/start.sh
chmod 644 /opt/payment/bin/start.sh
sed -i 's#^ExecStart=.*#ExecStart=/opt/payment/bin/strat.sh#' /etc/systemd/system/payment-api.service
systemctl daemon-reload; systemctl start payment-api 2>/dev/null; true
touch /opt/.lab-ready
