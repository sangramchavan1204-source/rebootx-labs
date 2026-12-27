#!/bin/bash
systemctl is-active -q order-api && curl -fs -m 5 http://localhost:8192 | grep -q "order-api OK" && grep -q '8192),H' /opt/apps/order-api.py
