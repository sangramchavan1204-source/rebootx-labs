#!/bin/bash
systemctl is-active -q payment-api && curl -fs -m 5 http://localhost:8194 | grep -q "payment-api OK"
