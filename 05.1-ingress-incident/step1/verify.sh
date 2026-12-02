#!/bin/bash
set -euo pipefail
[ "$(kubectl get deployment traefik -n ingress-lab -o jsonpath='{.status.readyReplicas}')" = "1" ]
[ "$(kubectl get deployment web -n ingress-lab -o jsonpath='{.status.readyReplicas}')" = "2" ]
[ "$(kubectl get deployment api -n ingress-lab -o jsonpath='{.status.readyReplicas}')" = "1" ]
[ "$(kubectl get ingress site-routes -n ingress-lab -o jsonpath='{.spec.rules[0].host}')" = "web.lab.test" ]
[ "$(kubectl get ingress site-routes -n ingress-lab -o jsonpath='{.spec.rules[1].host}')" = "api.lab.test" ]
kubectl exec -n ingress-lab client -- curl -fsS -H 'Host: web.lab.test' --max-time 10 http://traefik 2>/dev/null | grep -q 'Welcome to nginx'
kubectl exec -n ingress-lab client -- curl -fsS -H 'Host: api.lab.test' --max-time 10 http://traefik 2>/dev/null | grep -q 'API healthy'
