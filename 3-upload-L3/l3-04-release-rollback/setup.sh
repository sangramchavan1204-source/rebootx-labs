#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
mkdir -p /opt/shop/releases/{2.2.0,2.3.0,2.4.0}
for v in 2.2.0 2.3.0 2.4.0; do c=200; m="shop $v OK"; [ $v = 2.4.0 ] && { c=500; m="shop $v ERROR: missing config key payment.url"; }
cat > /opt/shop/releases/$v/app.py <<EOF
import http.server
class H(http.server.BaseHTTPRequestHandler):
    def do_GET(s): s.send_response($c); s.end_headers(); s.wfile.write(b"$m\\n")
    def log_message(s,*a): pass
http.server.ThreadingHTTPServer(("0.0.0.0",8199),H).serve_forever()
EOF
done
ln -sfn /opt/shop/releases/2.4.0 /opt/shop/current
printf '[Unit]\nDescription=Online shop\n[Service]\nExecStart=/usr/bin/python3 /opt/shop/current/app.py\n' > /etc/systemd/system/shop.service
systemctl daemon-reload; systemctl start shop; sleep 1
touch /opt/.lab-ready
