#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
export KUBECONFIG=${KUBECONFIG:-/etc/kubernetes/admin.conf}
until kubectl get nodes 2>/dev/null | grep -q ' Ready'; do sleep 2; done
until kubectl get serviceaccount default >/dev/null 2>&1; do sleep 1; done
kubectl create namespace prod
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: ConfigMap
metadata: {name: payment-config, namespace: prod}
data: {DB_HOST: paydb.internal, LOG_LEVEL: info}
---
apiVersion: v1
kind: ConfigMap
metadata: {name: payment-config-old, namespace: prod}
data: {LOG_LEVEL: debug}
---
apiVersion: apps/v1
kind: Deployment
metadata: {name: payment-api, namespace: prod}
spec:
  replicas: 1
  selector: {matchLabels: {app: payment-api}}
  template:
    metadata: {labels: {app: payment-api}}
    spec:
      terminationGracePeriodSeconds: 1
      containers:
      - name: payment-api
        image: busybox:1.36
        command: ["sh","-c","echo Starting payment-api; if [ -z \"$DB_HOST\" ]; then echo FATAL: DB_HOST is not set; exit 1; fi; echo Connected to $DB_HOST; sleep 86400"]
        envFrom:
        - configMapRef: {name: payment-config-old}
EOF
for i in $(seq 60); do kubectl -n prod get pods | grep -qE 'CrashLoop|Error' && break; sleep 2; done; true
touch /opt/.lab-ready
