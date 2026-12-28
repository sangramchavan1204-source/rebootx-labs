#!/bin/bash
[ "$(readlink -f /opt/shop/current)" = /opt/shop/releases/2.3.0 ] && [ -f /opt/shop/releases/2.4.0/app.py ] && curl -fs -m 5 http://localhost:8199/health | grep -q "shop 2.3.0 OK"
