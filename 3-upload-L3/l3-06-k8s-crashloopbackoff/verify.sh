#!/bin/bash
export KUBECONFIG=${KUBECONFIG:-/etc/kubernetes/admin.conf}
[ -z "$(kubectl -n prod get cm payment-config-old -o jsonpath='{.data.DB_HOST}')" ] || exit 1
kubectl -n prod rollout status deployment/payment-api --timeout=20s >/dev/null 2>&1 || exit 1
sleep 3
[ "$(kubectl -n prod get deploy payment-api -o jsonpath='{.status.readyReplicas}')" -ge 1 ] || exit 1
d=$(kubectl -n prod get deploy payment-api -o json)
grep -q 'DB_HOST is not set' <<< "$d" && grep -q '"name": "payment-config"' <<< "$d"
