#!/bin/bash
[ "$(tr -d '[:space:]' < /root/answer.txt)" = "$(grep -c ERROR /opt/app/logs/app.log)" ]
