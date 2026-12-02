#!/bin/bash
set -o pipefail
a=$(kubectl get pod server -n cross-node -o jsonpath='{.spec.nodeName}' 2>/dev/null)
b=$(kubectl get pod client -n cross-node -o jsonpath='{.spec.nodeName}' 2>/dev/null)
[ -n "$a" ] && [ -n "$b" ] && [ "$a" != "$b" ] || exit 1
! kubectl get networkpolicy block-web -n cross-node >/dev/null 2>&1 || exit 1
kubectl exec -n cross-node client -- curl -fsS --max-time 8 http://cross-web 2>/dev/null | grep -q 'Welcome to nginx'
