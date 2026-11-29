#!/bin/bash
set -euo pipefail
# Automatic assessment: real connectivity and health, not just resource existence.
[ "$(kubectl get deployment web-app -n network-lab -o jsonpath='{.status.readyReplicas}')" = "2" ]
[ "$(kubectl get svc web-service -n network-lab -o jsonpath='{.spec.ports[0].targetPort}')" = "80" ]
ip=$(kubectl get svc web-service -n network-lab -o jsonpath='{.spec.clusterIP}')
[ -n "$ip" ] && [ "$ip" != "None" ]
kubectl exec -n network-lab toolbox -- wget -qO- -T 8 http://web-service 2>/dev/null | grep -q 'Welcome to nginx'
