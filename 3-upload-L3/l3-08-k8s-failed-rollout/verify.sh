#!/bin/bash
export KUBECONFIG=${KUBECONFIG:-/etc/kubernetes/admin.conf}
[ "$(kubectl -n web get deploy customer-web -o jsonpath='{.spec.template.spec.containers[0].image}')" = nginx:1.27-alpine ] &&
kubectl -n web rollout status deployment/customer-web --timeout=20s >/dev/null 2>&1 && [ "$(kubectl -n web get deploy customer-web -o jsonpath='{.status.readyReplicas}')" -ge 2 ]
