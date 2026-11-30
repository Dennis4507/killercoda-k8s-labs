#!/bin/bash
test "$(kubectl get deploy traefik -n ingress-lab -o jsonpath='{.status.readyReplicas}' 2>/dev/null)" = "1" &&
test "$(kubectl get svc traefik -n ingress-lab -o jsonpath='{.spec.ports[0].nodePort}' 2>/dev/null)" = "30080" &&
kubectl get ingressclass traefik >/dev/null 2>&1
