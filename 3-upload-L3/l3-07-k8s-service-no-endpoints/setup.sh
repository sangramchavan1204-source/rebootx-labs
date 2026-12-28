#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
export KUBECONFIG=${KUBECONFIG:-/etc/kubernetes/admin.conf}
until kubectl get nodes 2>/dev/null | grep -q ' Ready'; do sleep 2; done
until kubectl get serviceaccount default >/dev/null 2>&1; do sleep 1; done
kubectl create namespace shop
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: orders, namespace: shop}
spec:
  replicas: 2
  selector: {matchLabels: {app: orders}}
  template:
    metadata: {labels: {app: orders}}
    spec:
      containers:
      - name: orders
        image: nginx:1.27-alpine
        ports: [{containerPort: 80}]
---
apiVersion: v1
kind: Service
metadata: {name: orders, namespace: shop}
spec:
  selector: {app: order}
  ports: [{port: 80, targetPort: 8080}]
EOF
kubectl -n shop rollout status deployment/orders --timeout=180s; true
touch /opt/.lab-ready
