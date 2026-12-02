#!/bin/bash
set -o pipefail
ip=$(kubectl get pod server -n cross-node -o jsonpath='{.status.podIP}' 2>/dev/null)
[ -n "$ip" ] || exit 1
kubectl exec -n cross-node client -- curl -fsS --max-time 8 "http://$ip" 2>/dev/null | grep -q 'Welcome to nginx'
