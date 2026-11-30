#!/bin/bash
kubectl exec -n ingress-lab client -- curl -fsS --max-time 8 http://web-svc 2>/dev/null | grep -q 'Welcome to nginx' || exit 1
kubectl exec -n ingress-lab client -- curl -fsS --max-time 8 http://api-svc 2>/dev/null | grep -q 'API healthy'
