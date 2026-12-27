#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
mkdir -p /opt/incident
cat > /opt/incident/alert.txt <<'EOF'
ALERT: upi-gateway error rate high
Impact: about 35% of UPI payments are failing. The other UPI payments succeed.
Workaround: customers can pay by card.
EOF
cat > /opt/incident/priority_matrix.txt <<'EOF'
P1 - Critical service completely down, no workaround
P2 - Critical service partly failing, or a workaround exists
P3 - Non-critical service affected, few users
P4 - Question or cosmetic issue, no service impact
Critical services: upi-gateway, card-payments, login
EOF
python3 - <<'EOF'
import random
random.seed(3)
with open('/opt/incident/app.log','w') as f:
    t=11*3600
    while t<12*3600+1200:
        ts='2026-12-15 %02d:%02d:%02d'%(t//3600,t%3600//60,t%60)
        s=random.choice(['upi-gateway','upi-gateway','card-payments','login','statement-svc'])
        if t<11*3600+600 and s=='statement-svc': f.write(ts+' ERROR statement-svc PDF template not found\n')
        elif s=='upi-gateway' and t>=11*3600+42*60 and random.random()<.35: f.write(ts+' ERROR upi-gateway Bank switch timeout after 30s\n')
        elif s=='upi-gateway' and t>=11*3600+38*60 and random.random()<.3: f.write(ts+' WARN upi-gateway Bank switch response slow\n')
        else: f.write(ts+' INFO '+s+' Request completed\n')
        t+=random.randint(4,15)
EOF
touch /opt/.lab-ready
