#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
mkdir -p /opt/rca
python3 - <<'EOF'
import random
random.seed(17)
ts=lambda t:'2026-12-15 %02d:%02d:%02d'%(t//3600,t%3600//60,t%60)
g,a,d=[],[],[]
s0=14*3600+10*60; s1=s0+420
d.append((s0-300,'INFO session=3920 job=STATS_REFRESH started on table AUDIT'))
d.append((s0-200,'INFO session=3920 job=STATS_REFRESH finished'))
d.append((s0-5,'INFO session=4471 job=EOD_RECON started, LOCK TABLE accounts IN EXCLUSIVE MODE'))
d.append((s1,'INFO session=4471 job=EOD_RECON finished, lock released'))
t=14*3600; n=100100
while t<14*3600+1800:
    x='TXN%d'%n; n+=random.randint(1,3)
    if s0<=t<s1-35:
        a.append((t+1,'INFO %s transfer request received'%x)); d.append((t+2,'WARN %s UPDATE accounts waiting, blocked by session 4471'%x))
        a.append((t+30,'ERROR %s query timeout after 28s, waiting for database'%x)); g.append((t+31,'%s POST /transfer 504 31000ms'%x))
    else:
        c=random.random()<.03
        a.append((t+1,('ERROR %s validation failed: invalid IFSC code'%x) if c else 'INFO %s transfer completed'%x)); g.append((t+1,'%s POST /transfer %s %dms'%(x,'400' if c else '200',random.randint(90,400))))
    t+=random.randint(5,20)
for f,l in(('gateway',g),('app',a),('db',d)):
    l.sort(key=lambda r:r[0]); open('/opt/rca/%s.log'%f,'w').writelines('%s %s\n'%(ts(q),m) for q,m in l)
EOF
touch /opt/.lab-ready
