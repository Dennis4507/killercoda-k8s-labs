#!/bin/bash
test "$(kubectl get svc web-service -n network-lab -o jsonpath='{.spec.ports[0].targetPort}' 2>/dev/null)" = "80" || exit 1
test "$(kubectl get deployment web-app -n network-lab -o jsonpath='{.status.readyReplicas}' 2>/dev/null)" = "2" || exit 1
kubectl exec -n network-lab toolbox -- wget -qO- -T 5 http://web-service 2>/dev/null | grep -q 'Welcome to nginx'
