#!/bin/bash
export KUBECONFIG=${KUBECONFIG:-/etc/kubernetes/admin.conf}
[ "$(kubectl -n shop get deploy orders -o jsonpath='{.spec.template.metadata.labels.app}')" = orders ] || exit 1
[ -n "$(kubectl -n shop get endpoints orders -o jsonpath='{.subsets[*].addresses[*].ip}')" ] || exit 1
curl -fs -o /dev/null -m 5 "http://$(kubectl -n shop get svc orders -o jsonpath='{.spec.clusterIP}')"
