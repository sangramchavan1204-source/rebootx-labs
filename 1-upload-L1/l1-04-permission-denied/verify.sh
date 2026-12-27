#!/bin/bash
[ "$(stat -c '%U:%G %a' /opt/payment/config/app.properties)" = "appuser:appuser 640" ]
