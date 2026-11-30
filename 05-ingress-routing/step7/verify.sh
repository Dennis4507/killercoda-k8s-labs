#!/bin/bash
test "$(kubectl get ingress site-routes -n ingress-lab -o jsonpath='{.spec.ingressClassName}' 2>/dev/null)" = "traefik" || exit 1
kubectl get ingress site-routes -n ingress-lab -o jsonpath='{.spec.rules[*].host}' | grep -q 'api.lab.test'
