#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
export KUBECONFIG=${KUBECONFIG:-/etc/kubernetes/admin.conf}
until kubectl get nodes 2>/dev/null | grep -q ' Ready'; do sleep 2; done
until kubectl get serviceaccount default >/dev/null 2>&1; do sleep 1; done
kubectl create namespace web
kubectl -n web create deployment customer-web --image=nginx:1.27-alpine --replicas=2
kubectl -n web rollout status deployment/customer-web --timeout=180s
kubectl -n web set image deployment/customer-web nginx=nginx:1.27-alpin
for i in $(seq 60); do kubectl -n web get pods | grep -qE 'ImagePull' && break; sleep 2; done; true
touch /opt/.lab-ready
