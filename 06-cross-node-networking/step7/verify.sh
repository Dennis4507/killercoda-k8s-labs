#!/bin/bash
set -o pipefail
test "$(kubectl get svc cross-web -n cross-node -o jsonpath='{.spec.selector.app}' 2>/dev/null)" = "web-cross" || exit 1
kubectl exec -n cross-node client -- curl -fsS --max-time 8 http://cross-web 2>/dev/null | grep -q 'Welcome to nginx'
