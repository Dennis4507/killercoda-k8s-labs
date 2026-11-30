#!/bin/bash
test "$(kubectl get ingress site-routes -n ingress-lab -o jsonpath='{.spec.rules[1].http.paths[0].backend.service.name}' 2>/dev/null)" = "api-svc" || exit 1
kubectl exec -n ingress-lab client -- curl -fsS -H 'Host: web.lab.test' --max-time 10 http://traefik 2>/dev/null | grep -q 'Welcome to nginx' || exit 1
kubectl exec -n ingress-lab client -- curl -fsS -H 'Host: api.lab.test' --max-time 10 http://traefik 2>/dev/null | grep -q 'API healthy'
