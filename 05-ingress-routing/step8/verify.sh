#!/bin/bash
kubectl exec -n ingress-lab client -- curl -fsS -H 'Host: web.lab.test' --max-time 10 http://traefik 2>/dev/null | grep -q 'Welcome to nginx' || exit 1
kubectl exec -n ingress-lab client -- curl -fsS -H 'Host: api.lab.test' --max-time 10 http://traefik 2>/dev/null | grep -q 'API healthy'
