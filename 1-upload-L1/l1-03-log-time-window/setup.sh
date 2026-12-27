#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
mkdir -p /opt/portal/logs
python3 - <<'EOF'
import random
random.seed(7)
with open('/opt/portal/logs/portal.log','w') as f:
    t=9*3600
    while t<12*3600:
        p=0.25 if 36000<=t<37800 else 0.03
        lvl='ERROR' if random.random()<p else random.choice(['INFO','INFO','INFO','WARN'])
        msg={'ERROR':'Login failed: authentication service timeout','WARN':'Slow response, previous ERROR retry pending','INFO':'Login successful'}[lvl]
        f.write('2026-12-15 %02d:%02d:%02d %s user=%d %s\n'%(t//3600,t%3600//60,t%60,lvl,random.randint(1000,9999),msg))
        t+=random.randint(3,14)
EOF
touch /opt/.lab-ready
